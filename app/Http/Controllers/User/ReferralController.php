<?php

namespace App\Http\Controllers\User;

use App\Http\Controllers\Controller;
use App\Models\Referral;
use Illuminate\Http\Request;

class ReferralController extends Controller
{
    public function referralList(){
        $user =session()->get('user');
        $referrals = Referral::with('referrer', 'referredUser', 'points')->where('referrer_id', $user->id)->paginate(10);
        return response()->json([
            'success' => true,
            'referrals' => $referrals
        ]);
    }
}
