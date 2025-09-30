<?php

namespace App\Http\Controllers\User;

use App\Http\Controllers\Controller;
use App\Models\PointLedger;
use App\Models\Referral;
use App\Models\ReferralClick;
use App\Models\ReferralProfile;
use Illuminate\Http\Request;

class DashboardController extends Controller
{
    //redirect to register
    public function redirectToRegister(Request $request, $referral_code)
    {
        // cookie set
        $profile = ReferralProfile::where('referral_code', $referral_code)->first();

        if (!$profile) {
            return redirect('/')->with('error', 'Invalid referral code.');
        }

        // ReferralClick::create([
        //     'referral_code' => $referral_code,
        //     'ip' => $request->ip(),
        // ]);

        ReferralClick::updateOrCreate(
            [
                'referral_code' => $referral_code,
                'ip' => $request->ip()
            ],
            [
                'updated_at' => now()
            ]
        );

        // Cookie set 30 days
        return redirect('/')
            ->withCookie(cookie('referral_code', $profile->referral_code, 60 * 24 * 30));
    }

    public function calculation(){
        $user = session()->get('user');
        $totalPending = Referral::where('referrer_id', $user->id)->where('status', '!=', 'approved')->where('status', 'pending')->count();
        $totalApproved = Referral::where('referrer_id', $user->id)->where('status', 'approved')->count();
        $totalRejected = Referral::where('referrer_id', $user->id)->where('status', 'denied')->count();

        $totalRewards = PointLedger::where('user_id', $user->id)->where('type', 'referral_bonus')->sum('points');
        $referralProfile = ReferralProfile::where('user_id', $user->id)->first();
        return response()->json([
            'success' => true,
            'totalPending' => $totalPending,
            'totalApproved' => $totalApproved,
            'totalRejected' => $totalRejected,
            'totalRewards' => $totalRewards,
            'referralProfile' => $referralProfile,
        ]);
    }
}
