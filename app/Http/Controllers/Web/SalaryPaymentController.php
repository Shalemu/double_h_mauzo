<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\SalaryPayment;
use App\Models\Staff;
use App\Services\Accounting\MoneyAccounts;
use App\Services\Accounting\SalaryPosting;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;

/**
 * Human Resource › Salary Payments: a month's salaries are entered (one by
 * one, or prepared for every staff member from their wages), then approved.
 * Approving posts the salary to the ledger from the chosen money account,
 * which must hold enough.
 */
class SalaryPaymentController extends Controller
{
    /** Statuses that hold a staff member's salary for the month. */
    private const LIVE = [SalaryPayment::PENDING, SalaryPayment::APPROVED];

    public function __construct(private MoneyAccounts $money, private SalaryPosting $posting)
    {
    }

    public function index(Request $request)
    {
        $period = $this->period($request->query('period'));
        $status = in_array($request->query('status'), [SalaryPayment::PENDING, SalaryPayment::APPROVED, SalaryPayment::REJECTED, SalaryPayment::CANCELLED], true)
            ? $request->query('status') : null;
        $search = trim((string) $request->query('q'));

        $base = SalaryPayment::where('period', $period);
        $salaries = (clone $base)->with(['staff' => fn ($q) => $q->withTrashed()->with('shop', 'role')->withCount('accessShops'), 'paidFrom', 'creator', 'approver'])
            ->when($status, fn ($q) => $q->where('status', $status))
            ->when($search !== '', fn ($q) => $q->whereHas('staff', fn ($s) => $s->withTrashed()->where(fn ($w) => $w
                ->where('first_name', 'like', "%{$search}%")->orWhere('last_name', 'like', "%{$search}%")->orWhere('phone', 'like', "%{$search}%"))))
            ->orderByRaw("field(status, 'pending', 'approved', 'rejected', 'cancelled')")->latest('id')
            ->paginate(20)->withQueryString();

        $totals = (clone $base)->groupBy('status')->selectRaw('status, count(*) as count, coalesce(sum(amount), 0) as amount')
            ->get()->keyBy('status');

        $staff = Staff::with('shop', 'role')->withCount('accessShops')->orderBy('first_name')->orderBy('last_name')->get();
        $paidIds = (clone $base)->whereIn('status', self::LIVE)->pluck('staff_id')->all();
        $unpaid = $staff->whereNotIn('id', $paidIds);

        $user = Auth::user();

        return view('pages.hr.salaries.index', [
            'period' => $period,
            'periodLabel' => \Illuminate\Support\Carbon::createFromFormat('!Y-m', $period)->format('F Y'),
            'status' => $status,
            'search' => $search,
            'salaries' => $salaries,
            'totals' => $totals,
            'staff' => $staff,
            'unpaid' => $unpaid,
            'unpaidWithWages' => $unpaid->filter(fn ($s) => (float) $s->wages > 0),
            'canManage' => $user->hasPermission('salaries.manage'),
            'canApprove' => $user->hasPermission('salaries.approve'),
            'canLedger' => $user->hasPermission('journal.view'),
            'hasAccounts' => $this->money->all()->isNotEmpty(),
            'checking' => MoneyAccounts::checking(),
        ]);
    }

    public function create(Request $request)
    {
        if ($this->money->all()->isEmpty()) {
            return redirect()->route('hr.salaries.index')->with('error', 'Set up the money accounts in the Chart of Accounts before entering salaries.');
        }

        $period = $this->period($request->query('period'));
        $paidIds = SalaryPayment::where('period', $period)->whereIn('status', self::LIVE)->pluck('staff_id')->all();

        return view('pages.hr.salaries.create', [
            'period' => $period,
            'staff' => Staff::with('shop', 'role')->withCount('accessShops')->orderBy('first_name')->orderBy('last_name')->get(),
            'paidIds' => $paidIds,
            'selectedStaff' => $request->query('staff'),
        ]);
    }

    public function store(Request $request)
    {
        $data = $request->validate([
            'staff_id' => ['required', 'integer'],
            'period' => ['required', 'date_format:Y-m'],
            'amount' => ['required', 'numeric', 'min:1', 'max:999999999'],
            'paid_from_account_id' => ['nullable', 'integer'],
            'note' => ['nullable', 'string', 'max:255'],
        ]);

        $staff = Staff::find($data['staff_id']);
        if (!$staff) {
            return $this->fail('Choose a staff member.');
        }
        if (SalaryPayment::where('staff_id', $staff->id)->where('period', $data['period'])->whereIn('status', self::LIVE)->exists()) {
            return $this->fail($staff->full_name . ' already has a salary for ' . $this->label($data['period']) . '. Reject or cancel it first to enter a new one.');
        }

        try {
            $account = $this->money->resolve($data['paid_from_account_id'] ?? null, 'expense_payment');
        } catch (ValidationException $e) {
            return $this->fail(collect($e->errors())->flatten()->first());
        }

        SalaryPayment::create([
            'staff_id' => $staff->id,
            'shop_id' => $staff->shop_id,
            'period' => $data['period'],
            'amount' => $data['amount'],
            'paid_from_account_id' => $account?->id,
            'note' => $data['note'] ?? null,
            'status' => SalaryPayment::PENDING,
            'created_by' => Auth::id(),
        ]);

        return redirect()->route('hr.salaries.index', ['period' => $data['period']])
            ->with('success', 'Salary for ' . $staff->full_name . ' (' . $this->label($data['period']) . ') added. It is waiting for approval.');
    }

    /** A pending salary for every staff member with wages who has none for the month. */
    public function prepare(Request $request)
    {
        $data = $request->validate([
            'period' => ['required', 'date_format:Y-m'],
            'paid_from_account_id' => ['nullable', 'integer'],
        ]);

        try {
            $account = $this->money->resolve($data['paid_from_account_id'] ?? null, 'expense_payment');
        } catch (ValidationException $e) {
            return $this->fail(collect($e->errors())->flatten()->first());
        }

        $have = SalaryPayment::where('period', $data['period'])->whereIn('status', self::LIVE)->pluck('staff_id')->all();
        $staff = Staff::whereNotIn('id', $have)->where('wages', '>', 0)->get();

        DB::transaction(function () use ($staff, $data, $account) {
            foreach ($staff as $member) {
                SalaryPayment::create([
                    'staff_id' => $member->id,
                    'shop_id' => $member->shop_id,
                    'period' => $data['period'],
                    'amount' => $member->wages,
                    'paid_from_account_id' => $account?->id,
                    'status' => SalaryPayment::PENDING,
                    'created_by' => Auth::id(),
                ]);
            }
        });

        return redirect()->route('hr.salaries.index', ['period' => $data['period']])->with(
            $staff->isEmpty() ? 'warning' : 'success',
            $staff->isEmpty()
                ? 'Nothing to prepare: every staff member with wages already has a salary for ' . $this->label($data['period']) . '.'
                : $staff->count() . ' salaries prepared for ' . $this->label($data['period']) . ' from staff wages (Tsh ' . number_format($staff->sum('wages'), 2) . '). Check them, then approve.'
        );
    }

    public function approve(SalaryPayment $salary)
    {
        try {
            $salary = $this->posting->approve($salary);
        } catch (ValidationException $e) {
            return back()->with('error', collect($e->errors())->flatten()->first());
        }

        return back()->with('success', 'Salary of Tsh ' . number_format($salary->amount, 2) . ' for ' . $salary->staffName()
            . ' approved and recorded in the ledger (paid from ' . ($salary->paidFrom?->name ?? 'the money account') . ').');
    }

    /**
     * Approve every pending salary of the month, one after the other. One
     * that its account can't cover stays pending and is listed.
     */
    public function approveAll(Request $request)
    {
        $period = $this->period($request->input('period'));
        $pending = SalaryPayment::with('staff')->where('period', $period)->where('status', SalaryPayment::PENDING)->orderBy('id')->get();
        if ($pending->isEmpty()) {
            return back()->with('warning', 'There is nothing waiting for approval in ' . $this->label($period) . '.');
        }

        $approved = 0;
        $total = 0.0;
        $skipped = [];
        foreach ($pending as $salary) {
            try {
                $this->posting->approve($salary);
                $approved++;
                $total += $salary->amount;
            } catch (ValidationException $e) {
                $skipped[] = $salary->staffName() . ': ' . collect($e->errors())->flatten()->first();
            }
        }

        $message = $approved
            ? $approved . ' ' . ($approved === 1 ? 'salary' : 'salaries') . ' approved for ' . $this->label($period) . ' (Tsh ' . number_format($total, 2) . ') and recorded in the ledger.'
            : 'No salary could be approved.';
        if ($skipped) {
            $message .= ' Still waiting: ' . implode(' ', array_slice($skipped, 0, 5)) . (count($skipped) > 5 ? ' (and ' . (count($skipped) - 5) . ' more)' : '');
        }

        return back()->with($skipped ? ($approved ? 'warning' : 'error') : 'success', $message);
    }

    public function reject(Request $request, SalaryPayment $salary)
    {
        $data = $request->validate(['reason' => ['required', 'string', 'max:255']]);
        if (!$salary->isPending()) {
            return back()->with('error', 'Only a salary waiting for approval can be rejected.');
        }

        $salary->update(['status' => SalaryPayment::REJECTED, 'status_reason' => $data['reason']]);

        return back()->with('success', 'Salary for ' . $salary->staffName() . ' rejected.');
    }

    public function cancel(Request $request, SalaryPayment $salary)
    {
        $data = $request->validate(['reason' => ['required', 'string', 'max:255']]);

        try {
            $salary = $this->posting->cancel($salary, $data['reason']);
        } catch (ValidationException $e) {
            return back()->with('error', collect($e->errors())->flatten()->first());
        }

        return back()->with('success', 'Salary for ' . $salary->staffName() . ' cancelled. Its ledger entry was reversed, so the money is back in the account.');
    }

    public function destroy(SalaryPayment $salary)
    {
        if ($salary->isApproved() || $salary->status === SalaryPayment::CANCELLED) {
            return back()->with('error', 'An approved salary is in the ledger and is kept. Cancel it instead.');
        }

        $salary->delete();

        return back()->with('success', 'Salary entry deleted.');
    }

    private function period(?string $value): string
    {
        return is_string($value) && preg_match('/^\d{4}-(0[1-9]|1[0-2])$/', $value) ? $value : now()->format('Y-m');
    }

    private function label(string $period): string
    {
        return \Illuminate\Support\Carbon::createFromFormat('!Y-m', $period)->format('F Y');
    }

    private function fail(string $message)
    {
        return back()->withInput()->with('error', $message);
    }
}
