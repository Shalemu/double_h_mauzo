<?php

namespace App\Providers;

use Illuminate\Cache\RateLimiting\Limit;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\RateLimiter;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Bootstrap any application services.
     *
     * @return void
     */
    public function boot()
    {
        // Mobile login: 5 tries a minute per account per IP. Counting per
        // account (not only per IP) matters because a shop's staff share one
        // Wi-Fi IP — one person's typos must not lock out everyone else.
        RateLimiter::for('api-login', fn (Request $request) => Limit::perMinute(5)
            ->by(strtolower((string) $request->input('username')) . '|' . $request->ip()));

        // Accounting: post sales, purchases, supplier payments and expenses
        // to the ledger as they are saved (Accounting › Posting Settings).
        \App\Services\Accounting\PostingQueue::listen();
        // Inventory ledger: every change in a product's stock is recorded.
        \App\Services\Inventory\StockLedger::listen();
        // One list of money accounts and balances per request.
        $this->app->scoped(\App\Services\Accounting\MoneyAccounts::class);
    }

    /**
     * Register any application services.
     *
     * @return void
     */
    public function register()
    {
        //
    }
}
