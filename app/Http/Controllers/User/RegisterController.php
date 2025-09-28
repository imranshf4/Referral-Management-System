<?php

namespace App\Http\Controllers\User;

use App\Http\Controllers\Controller;
use App\Models\PointLedger;
use App\Models\Referral;
use App\Models\ReferralProfile;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Throwable;
use Illuminate\Support\Str;

class RegisterController extends Controller
{
    //register
    public function register(Request $request)
    {
        $validate = $request->validate([
            'name' => 'required',
            'phone' => 'nullable',
            'email' => 'required|email||unique:users,email',
            'password' => 'required|min:6|confirmed',
        ]);

        $referral_code = $request->cookie('referral_code');


        try {

            if ($referral_code) {
                $referral_profile = ReferralProfile::with('user')->where('referral_code', $referral_code)->first();

                if ($referral_profile) {
                    $id = User::insertGetId([
                        'name' => $request->name,
                        'email' => $request->email,
                        'phone' => $request->phone,
                        'password' => Hash::make($request->password),
                        'created_at' => now(),
                    ]);

                    do {
                        $code = Str::upper(Str::random(6));
                    } while (ReferralProfile::where('referral_code', $code)->exists());

                    ReferralProfile::insert([
                        'user_id' => $id,
                        'referral_code' => $code,
                        'referral_url' => '/r/' . $code,
                        'created_at' => now(),
                    ]);

                    $referral_id = Referral::insertGetId([
                        'referrer_id' => $referral_profile->user_id,
                        'referred_user_id' => $id,
                        'referred_email' => $request->email,
                        'referred_phone' => $request->phone,
                        'status' => 'pending',
                        'created_at' => now(),
                    ]);


                    PointLedger::insert([
                        'user_id' => $referral_profile->user_id,
                        'points' => 0,
                        'type' => 'pending',
                        'referral_id' => $referral_id,
                        'created_at' => now(),
                    ]);

                }
            } else {
                $id = User::insertGetId([
                    'name' => $request->name,
                    'email' => $request->email,
                    'phone' => $request->phone,
                    'password' => Hash::make($request->password),
                    'created_at' => now(),
                ]);

                do {
                    $code = Str::upper(Str::random(6));
                } while (ReferralProfile::where('referral_code', $code)->exists());

                ReferralProfile::insert([
                    'user_id' => $id,
                    'referral_code' => $code,
                    'referral_url' => '/r/' . $code,
                    'created_at' => now(),
                ]);
            }
        } catch (Throwable $th) {
            return response()->json([
                'success' => false,
                'message' => $th->getMessage()
            ], 500);
        }
        return response()->json([
            'success' => true,
            'redirect' => '/user/dashboard'
        ]);
    }
}
