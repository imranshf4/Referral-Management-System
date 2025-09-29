<?php
namespace App\Services;
use App\Events\ReferralApproved;
use App\Events\ReferralDenied;
use App\Models\Admin;
use App\Models\PointLedger;
use App\Models\Referral;
use Exception;
use Illuminate\Support\Facades\DB;

class ReferralService
{
    public function approved(Referral $referral, Admin $admin)
    {
        if ($referral->status !== 'pending') {
            throw new \Exception('Only pending referrals can be approved');
        }

        DB::transaction(function () use ($referral, $admin) {
            $referral->status = 'approved';
            $referral->admin_note = 'Approved by ' . $admin->id;
            $referral->save();

            $exists = PointLedger::where('type', 'referral_bonus')
                ->where('meta->referral_id', $referral->id)
                ->exists();

            if ($exists) {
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

    public function denyReferral(Referral $referral, int $adminId, ?string $note = null): Referral
    {
        if ($referral->status !== 'pending') {
            throw new Exception('Referral status must be pending to deny.');
        }

        $referral->status = 'denied';
        $referral->admin_note = $note;
        $referral->save();

        event(new ReferralDenied($referral));

        return $referral->fresh();
    }
}
