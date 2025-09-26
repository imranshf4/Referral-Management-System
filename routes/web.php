<?php

use App\Http\Controllers\Admin\LoginController as AdminLoginController;
use App\Http\Controllers\User\LoginController;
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

Route::middleware(['auth:user'])->group(function () {
    Route::get('/user/{any}', function () {
        return view('frontend.user.app');
    })->where('any', '.*');
});

//admin all route
Route::get('/admin/login', function () {
    return view('frontend.admin.app');
})->name('login');

Route::controller(AdminLoginController::class)->group(function () {
    Route::post('/api/admin/login', 'adminLogin');
});

Route::middleware(['auth:admin'])->group(function () {
    Route::get('/admin/{any}', function () {
        return view('frontend.admin.app');
    })->where('any', '.*');
});

