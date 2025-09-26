<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Admin;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;

class LoginController extends Controller
{
   public function adminLogin(Request $request)
    {
        // return $request->all();
        $user = Admin::where('email', $request->email)->first();
        // $user->email = $request->email;
        // $user->password = Hash::make($request->password);
        // $user->save();
        $password = Hash::make($request->password);
        // return $user;
        if ($user && Hash::check($request->password, $user->password)) {
            Auth::guard('admin')->login($user);

            // return 'tst';

            if (Auth::guard('admin')->check()) {
                return response()->json([
                    'success' => true,
                    'redirect' => '/dashboard',
                    'session_id' => session()->getId(),
                    'logged_in' => Auth::guard('admin')->check(),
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
}
