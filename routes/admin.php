<?php

use App\Http\Controllers\Admin\DashboardController;
use App\Http\Controllers\Admin\LoginController;
use Illuminate\Support\Facades\Route;

//admin all route
Route::get('/admin/login', function () {
    return view('frontend.admin.app');
})->name('login');

Route::controller(LoginController::class)->group(function () {
    Route::post('/api/admin/login', 'adminLogin');
});

Route::middleware(['auth:admin'])->group(function () {
    Route::get('/admin/{any}', function () {
        return view('frontend.admin.app');
    })->where('any', '.*');

    Route::post('/api/admin/logout', [LoginController::class, 'logout']);

    // dashboard route
    Route::prefix('/api/admin')->controller(DashboardController::class)->group(function () {
        Route::get('/user/list', 'userList');
        Route::get('/referral/list', 'referralList');
        Route::post('/referrals/{referral}/approve', [DashboardController::class, 'approveReferral']);
        Route::post('/referrals/{referral}/deny', [DashboardController::class, 'denyReferral']);
    });
});
