<?php

namespace App\Listeners;

use App\Events\ReferralApproved;
use App\Mail\ReferralApprovedMail;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Mail;

class SendReferralApprovedNotification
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
    public function handle(ReferralApproved $event): void
    {
        $referral = $event->referral;
        $user = $referral->referrer;
        $email = $user->email;

        //mask email address
        [$name, $domain] = explode('@', $email);
        $masked = substr($name, 0, 1) . str_repeat('*', max(strlen($name) - 1, 1)) . '@' . $domain;

        Mail::to($email)->send(new ReferralApprovedMail($referral));
    }
}
