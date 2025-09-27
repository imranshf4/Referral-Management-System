<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;

class EventServiceProvider extends ServiceProvider
{
    protected $listen = [
        \App\Events\ReferralApproved::class => [
            \App\Listeners\SendReferralApprovedNotification::class,
        ],
        \App\Events\ReferralDenied::class => [
            \App\Listeners\SendReferralDeniedNotification::class,
        ],
    ];
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap services.
     */
    public function boot(): void
    {
        //
    }
}
