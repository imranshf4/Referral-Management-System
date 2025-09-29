<?php

namespace App\Http\Controllers\User;

use App\Http\Controllers\Controller;
use App\Models\Referral;
use Illuminate\Http\Request;

class ReferralController extends Controller
{
    public function referralList(Request $request) {
        $per_page = $request->per_page ?? 30;
        $user =session()->get('user');
        $referrals = Referral::with('referrer', 'referredUser', 'points')->where('referrer_id', $user->id)->paginate($per_page);
        return response()->json([
            'success' => true,
            'referrals' => $referrals
        ]);
    }
}
