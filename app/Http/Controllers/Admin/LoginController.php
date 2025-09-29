<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Admin;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Session;

class LoginController extends Controller
{
   public function adminLogin(Request $request)
    {
        // return $request->all();
        $admin = Admin::where('email', $request->email)->first();
        // $admin->email = $request->email;
        // $admin->password = Hash::make($request->password);
        // $admin->save();
        $password = Hash::make($request->password);
        // return $admin;
        if ($admin && Hash::check($request->password, $admin->password)) {
            Session::put('admin', $admin);
            Auth::guard('admin')->login($admin);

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

    public function logout()
    {
        session()->flush();
        Auth::guard('admin')->logout();
        return response()->json([
            'success' => true,
            'message' => 'Successfully logged out'
        ]);
    }

}
