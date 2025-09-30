<?php

use App\Http\Controllers\User\DashboardController;
use App\Http\Controllers\User\LoginController;
use App\Http\Controllers\User\ReferralController;
use App\Http\Controllers\User\RegisterController;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Route;
use Phiki\Phast\Root;


// Route::get('/', function () {
//     return view('frontend.user.app');
// });

//user all route
Route::get('/', function () {
    return view('frontend.user.app');
})->name('login');

Route::controller(LoginController::class)->group(function () {
    Route::post('/api/login', 'userLogin');
    Route::post('/api/logout', 'logout');
});

Route::controller(RegisterController::class)->group(function () {
    Route::post('/api/register', 'register');
});

// dashboard route
Route::controller(DashboardController::class)->group(function () {
    Route::get('/r/{referral_code}', 'redirectToRegister');
    Route::get('/api/dashboard/calculation', 'calculation');
});

Route::middleware(['auth:user'])->group(function () {
    Route::get('/user/{any}', function () {
        return view('frontend.user.app');
    })->where('any', '.*');

    //referral route
    Route::controller(ReferralController::class)->group(function () {
        Route::get('/api/referral/list', 'referralList');
    });
});

############### admin route ###############
require __DIR__ . '/admin.php';
################ end admin route ###############
