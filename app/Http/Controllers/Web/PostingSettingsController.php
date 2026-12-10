<?php

namespace App\Http\Controllers\Web;

use App\Http\Controllers\Controller;
use App\Models\AccountMapping;
use App\Models\FinancialYear;
use App\Models\JournalEntry;
use App\Services\Accounting\AccountMappingService;
use App\Services\Accounting\AutoPosting;
use App\Services\Accounting\PostingSettings;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Throwable;

/**
 * Accounting › Posting Settings: switch automatic posting on, choose the
 * go-live date and what is posted, post the records that existed before,
 * and start fresh. Permission: accounts.posting.
 */
class PostingSettingsController extends Controller
{
    public function __construct(private AutoPosting $posting)
    {
    }

    public function index()
    {
        $goLive = PostingSettings::goLive();
        $suggestedGoLive = FinancialYear::current()?->start_date?->toDateString() ?? now()->startOfMonth()->toDateString();
        // Before anything is saved, count from the suggested date so the page
        // shows what will be waiting once posting is set up.
        $countFrom = $goLive ?? $suggestedGoLive;

        $sources = collect(AutoPosting::SOURCES)->map(function ($source, $key) use ($countFrom) {
            $type = $source['type'];
            $count = $this->posting->since($key, $countFrom)->count();
            $posted = $this->posting->since($key, $countFrom)->whereIn('id', $this->posting->postedIds($key))->count();

            return $source + [
                'enabled' => PostingSettings::sourceEnabled($key),
                'count' => $count,
                'posted' => $posted,
                'waiting' => $count - $posted,
                'amount' => (float) JournalEntry::where('source_type', $type)->where('status', JournalEntry::POSTED)->sum('total'),
            ];
        });

        // Mapping boxes still empty (they post to Suspense).
        $mapping = app(AccountMappingService::class);
        $mapped = $mapping->mappings();
        $empty = 0;
        foreach ($mapping->sections() as $section) {
            foreach ($section['items'] as $item) {
                foreach ($item['purposes'] as $purpose) {
                    $empty += $mapped->has(AccountMappingService::key($item['type'], $item['id'], $purpose)) ? 0 : 1;
                }
            }
        }

        $suspenseId = AccountMapping::where(['item_type' => 'general', 'item_id' => 0, 'purpose' => 'suspense'])->value('account_id');
        $suspense = $suspenseId
            ? (float) DB::table('journal_entry_lines')->where('account_id', $suspenseId)->selectRaw('coalesce(sum(credit - debit), 0) as balance')->value('balance')
            : 0;

        return view('pages.accounting.posting.index', [
            'enabled' => PostingSettings::enabled(),
            'goLive' => $goLive,
            'suggestedGoLive' => $suggestedGoLive,
            'sources' => $sources,
            'emptyBoxes' => $empty,
            'suspense' => $suspense,
            'automaticBefore' => $goLive
                ? JournalEntry::whereIn('source_type', self::automaticTypes())->whereDate('entry_date', '<', $goLive)->count()
                : 0,
            'recent' => JournalEntry::with('lines.account')->latest('id')->limit(8)->get(),
        ]);
    }

    public function update(Request $request)
    {
        $data = $request->validate([
            'go_live_date' => ['required', 'date', 'before_or_equal:' . now()->addYear()->toDateString()],
            'enabled' => ['nullable', 'boolean'],
            'sources' => ['nullable', 'array'],
            'sources.*' => ['string', 'in:' . implode(',', array_keys(AutoPosting::SOURCES))],
        ]);

        $before = PostingSettings::goLive();
        $enabled = $request->boolean('enabled');
        $goLive = \Illuminate\Support\Carbon::parse($data['go_live_date'])->toDateString();
        PostingSettings::save($enabled, $goLive, $data['sources'] ?? []);

        $message = $enabled
            ? 'Automatic posting is on for records from ' . date('d M Y', strtotime($goLive)) . '.'
            : 'Automatic posting is off. Nothing new is posted until you switch it on.';
        if ($enabled && $before !== $goLive) {
            $message .= ' Use "Post existing records" for what is already there.';
        }

        return back()->with('success', $message);
    }

    /**
     * Post every record since the go-live date that is not in the ledger
     * yet. Records already posted are left as they are.
     */
    public function postExisting()
    {
        $goLive = PostingSettings::goLive();
        if (!PostingSettings::enabled() || !$goLive) {
            return back()->with('error', 'Switch automatic posting on and save a go-live date first.');
        }

        @set_time_limit(600);
        $summary = [];
        $failures = [];
        $posting = $this->posting->fresh();

        foreach (AutoPosting::SOURCES as $key => $source) {
            if (!PostingSettings::sourceEnabled($key)) {
                continue;
            }
            $posted = 0;
            $posting->since($key, $goLive)->whereNotIn('id', $posting->postedIds($key))
                ->select('id')->orderBy('id')
                ->chunkById(200, function ($records) use ($posting, $key, $source, &$posted, &$failures) {
                    foreach ($records as $record) {
                        try {
                            $posted += $posting->sync($key, $record->id) === 'posted' ? 1 : 0;
                        } catch (Throwable $exception) {
                            $failures[] = $source['title'] . ' #' . $record->id . ': ' . $exception->getMessage();
                        }
                    }
                });

            if ($posted) {
                $summary[] = $source['title'] . ': ' . number_format($posted) . ' posted';
            }
        }

        $message = $summary ? implode('. ', $summary) . '.' : 'Everything was already posted.';

        return back()
            ->with($failures ? 'warning' : 'success', $message . ($failures ? ' ' . count($failures) . ' could not be posted: see below.' : ''))
            ->with('posting_failures', array_slice($failures, 0, 15));
    }

    /**
     * Remove the automatic entries dated before the go-live date (with their
     * reversals), so the books start clean. Manual entries are kept.
     */
    public function startFresh()
    {
        $goLive = PostingSettings::goLive();
        if (!$goLive) {
            return back()->with('error', 'Save a go-live date first.');
        }

        $removed = DB::transaction(function () use ($goLive) {
            // Only what automatic posting made: approved salaries are kept too.
            $automatic = JournalEntry::whereIn('source_type', self::automaticTypes())
                ->whereDate('entry_date', '<', $goLive)->pluck('id');
            $ids = $automatic->merge(
                JournalEntry::where('source_type', JournalEntry::REVERSAL)->whereIn('reversal_of_id', $automatic)->pluck('id')
            )->unique();

            // Entries whose reversal is being removed go back to "posted".
            JournalEntry::whereIn('reversed_by_id', $ids)->whereNotIn('id', $ids)
                ->update(['reversed_by_id' => null, 'status' => JournalEntry::POSTED, 'reversal_reason' => null]);

            return JournalEntry::whereIn('id', $ids)->delete();
        });

        return back()->with('success', $removed . ' automatic ' . ($removed === 1 ? 'entry' : 'entries') . ' dated before ' . date('d M Y', strtotime($goLive)) . ' removed. Manual entries were kept.');
    }

    /** Entry source types made by automatic posting (sales, purchases, ...). */
    private static function automaticTypes(): array
    {
        return array_column(AutoPosting::SOURCES, 'type');
    }
}
