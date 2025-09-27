<?php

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
});
