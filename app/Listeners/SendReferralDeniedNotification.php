<?php

namespace App\Listeners;

use App\Events\ReferralDenied;
use App\Mail\ReferralDeniedMail;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Mail;

class SendReferralDeniedNotification
{
    /**
     * Create the event listener.
     */
    public function __construct()
    {
        //
    }

    /**
     * Handle the event.
     */
    public function handle(ReferralDenied $event): void
    {
        $referral = $event->referral;
        $user = $referral->referrer;
        $email = $user->email;

        //mask email address
        [$name, $domain] = explode('@', $email);
        $masked = substr($name, 0, 1) . str_repeat('*', max(strlen($name) - 1, 1)) . '@' . $domain;

        // Send email via Gmail SMTP
        Mail::to($user->email)->send(new ReferralDeniedMail($referral));
        Log::info("Referral {$referral->id} denied. Notification email sent to {$masked}.");
    }
}
