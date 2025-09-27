<?php

use App\Models\PointLedger;
use Illuminate\Support\Facades\DB;

class ReferralService {
    public function approve(Referral $referral, User $admin) {
        if ($referral->status !== 'pending') {
            throw new \Exception('Only pending referrals can be approved');
        }

        DB::transaction(function() use ($referral, $admin) {
            $referral->status = 'approved';
            $referral->admin_note = 'Approved by ' . $admin->id;
            $referral->save();

            $exists = PointLedger::where('type','referral_bonus')
                        ->where('meta->referral_id', $referral->id)
                        ->exists();
            if ($exists) {
                // already credited
                return;
            }

            // create ledger
            PointLedger::create([
                'user_id' => $referral->referrer_id,
                'points' => 10,
                'type' => 'referral_bonus',
                'meta' => ['referral_id' => $referral->id, 'approved_by' => $admin->id],
            ]);

            // fire event
            event(new ReferralApproved($referral));
        });
    }
}
