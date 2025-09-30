<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Admin;
use App\Models\Referral;
use App\Models\User;
use App\Services\ReferralService;
use Illuminate\Http\Request;

class DashboardController extends Controller
{
    //referral sevice
    protected $referralService;
    public function __construct(ReferralService $referralService)
    {
        $this->referralService = $referralService;
    }

    //user list
    public function userList(Request $request)
    {
        $per_page = $request->per_page ?? 30;
        $users = User::where('status', 0)->paginate($per_page);
        return response()->json($users);
    }

    //referral list
    public function referralList(Request $request)
    {
        $per_page = $request->per_page ?? 30;
        $referrals = Referral::with('referrer', 'referredUser', 'points')->where('status', 'pending')->paginate($per_page);
        return response()->json([
            'success' => true,
            'referrals' => $referrals
        ]);
    }

    public function approveReferral(Request $request, Referral $referral)
    {
        $admin = session()->get('admin');
        // $admin = Admin::findOrFail($id);

        try {
            $this->referralService->approved($referral, $admin);
            return response()->json([
                'message' => 'Referral approved successfully',
                'referral' => $referral->fresh()
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'message' => 'Error: ' . $e->getMessage()
            ], 422);
        }
    }


    public function denyReferral(Request $request, Referral $referral)
    {
        $admin = session()->get('admin');
        try {
            $referral = $this->referralService->denyReferral(
                $referral,
                $admin->id,
                'Referral denied by admin'
            );

            return response()->json([
                'message' => 'Referral denied successfully',
                'referral' => $referral
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'message' => 'Error: ' . $e->getMessage()
            ], 422);
        }
    }

}
