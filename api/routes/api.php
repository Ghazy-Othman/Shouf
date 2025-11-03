<?php

use App\Http\Controllers\API\V1\AdController;
use App\Http\Controllers\API\V1\AIController;
use App\Http\Controllers\API\V1\AuthController;
use App\Http\Controllers\API\V1\TagController;
use App\Http\Controllers\API\V1\VendorController;
use Illuminate\Support\Facades\Route;

Route::get('/test', function () {
    return "Hello";
});

///==================================================
///                   Users
///==================================================
Route::prefix("users")->group(function () {
    //
    Route::prefix('/auth')->group(function () {
        //
        Route::post('/register', [AuthController::class, 'register']);
        Route::post('/login', [AuthController::class, 'login']);
        //
        Route::post('/forget-password', [AuthController::class, 'forgetPassword']);
        Route::post('/reset-password', [AuthController::class, 'resetPassword']);

        //
        Route::post('logout', [AuthController::class, 'logout'])->middleware(['auth:api']);
    });

    //
});

///==================================================
///                   Vendor
///==================================================
//
Route::middleware(['auth:api'])->prefix('vendors')->group(function () {
    //
    Route::post('/', [VendorController::class, 'store']);
    //
    Route::middleware(['role:vendor'])->group(function () {
        //
        Route::put('/', [VendorController::class, 'update']);

        //
        Route::get('/tags', [VendorController::class, 'getTags']);
        Route::post('/tags/add', [VendorController::class, 'addTags']);
        Route::put('/tags/update', [VendorController::class, 'updateTags']);
        Route::delete('/tags/delete', [VendorController::class, 'removeTags']);
    });
});

///==================================================
///                   Tags
///==================================================
//
Route::prefix('tags')->group(function () {
    Route::get('/', [TagController::class, 'index']);
    Route::post('/', [TagController::class, 'store']);
});

///==================================================
///                   Ads
///==================================================
//
Route::prefix('ads')->group(function () {
    //
    Route::get('/', [AdController::class, 'index']);
    Route::get('/{ad}', [AdController::class, 'show']);
    //
    Route::middleware(['auth:api', 'role:vendor'])->group(function () {
        Route::post('/', [AdController::class, 'store']);
        Route::put('/{ad}', [AdController::class, 'update']);
        Route::delete('/{ad}', [AdController::class, 'destroy']);
    });
});

//
Route::prefix('ai')->group(function () {
    //
    Route::post("/improve-ad", [AIController::class, 'improve']);
    Route::post('/suggest-new-tag', [AIController::class, 'suggestNewTag']);
    Route::post('/check-tag', [AIController::class, 'checkTag']);
});
