<?php

use App\Http\Controllers\User\LoginController;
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
});

Route::middleware(['auth:user'])->group(function () {
    Route::get('/user/{any}', function () {
        return view('frontend.user.app');
    })->where('any', '.*');
});

