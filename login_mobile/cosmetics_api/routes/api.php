<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\OrderController;
use App\Http\Controllers\UserNotificationController;

// PUBLIC
Route::prefix('auth')->group(function () {
    Route::post('/register', [AuthController::class, 'register']);
    Route::post('/login',    [AuthController::class, 'login']);
});

Route::get('/categories', [CategoryController::class, 'index']);
Route::get('/products',   [ProductController::class, 'index']);
Route::get('/products/{product}', [ProductController::class, 'show']);

// PROTECTED
Route::middleware('auth:sanctum')->group(function () {
    Route::get('/auth/me',    [AuthController::class, 'me']);
    Route::put('/auth/me',    [AuthController::class, 'updateProfile']);
    Route::post('/auth/logout', [AuthController::class, 'logout']);

    Route::get('/orders',        [OrderController::class, 'index']);
    Route::get('/orders/{order}',[OrderController::class, 'show']);
    Route::post('/orders',       [OrderController::class, 'store']);

    Route::get('/notifications',                [UserNotificationController::class, 'index']);
    Route::post('/notifications/{id}/read',     [UserNotificationController::class, 'markAsRead']);
});