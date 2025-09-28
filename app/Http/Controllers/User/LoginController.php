<?php

namespace App\Http\Controllers\User;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Session;

class LoginController extends Controller
{

    public function userLogin(Request $request)
    {
        // return $request->all();
        $user = User::where('email', $request->email)->first();
        // $user->email = $request->email;
        // $user->password = Hash::make($request->password);
        // $user->save();
        $password = Hash::make($request->password);
        // return $user;
        if ($user && Hash::check($request->password, $user->password)) {
            Session::put('user', $user);
            Auth::guard('user')->login($user);

            // return 'tst';

            if (Auth::guard('user')->check()) {
                return response()->json([
                    'success' => true,
                    'redirect' => '/user/dashboard',
                    'session_id' => session()->getId(),
                    'logged_in' => Auth::guard('user')->check(),
                ]);
            }

            return response()->json([
                'success' => false,
                'message' => 'Invalid credentials'
            ], 401);
        }

        return response()->json([
            'success' => false,
            'message' => 'Invalid credentials'
        ], 401);
    }

    public function logout()
    {
        session()->flush();
        Auth::guard('user')->logout();
        return response()->json([
            'success' => true,
            'message' => 'Successfully logged out'
        ]);
    }
}
