<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\DepartmentController;
use App\Http\Controllers\Api\ServiceController;
use App\Http\Controllers\Api\ConcernController;
use App\Http\Controllers\Api\AnnouncementController;
use App\Http\Controllers\Api\UserController;
use App\Http\Controllers\Api\MessageController;
use App\Http\Controllers\Api\NotificationController;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "api" middleware group. Make something great!
|
*/

// Public routes
Route::post('/auth/login', [AuthController::class, 'login']);
Route::post('/auth/register', [AuthController::class, 'register']);
Route::post('/auth/verify-firebase-token', [AuthController::class, 'verifyFirebaseToken']);

// Public data routes
Route::get('/departments', [DepartmentController::class, 'index']);
Route::get('/services', [ServiceController::class, 'index']);
Route::get('/announcements', [AnnouncementController::class, 'index']);

// Protected routes
Route::middleware('auth:sanctum')->group(function () {
    // User routes
    Route::get('/user', [UserController::class, 'profile']);
    Route::put('/user', [UserController::class, 'update']);
    Route::post('/auth/logout', [AuthController::class, 'logout']);
    
    // Department and Service details
    Route::get('/departments/{id}', [DepartmentController::class, 'show']);
    Route::get('/services/{id}', [ServiceController::class, 'show']);
    
    // Concern routes
    Route::apiResource('concerns', ConcernController::class);
    Route::post('/concerns/{concern}/messages', [ConcernController::class, 'addMessage']);
    Route::put('/concerns/{concern}/status', [ConcernController::class, 'updateStatus']);
    
    // Message routes
    Route::get('/messages', [MessageController::class, 'index']);
    Route::post('/messages', [MessageController::class, 'store']);
    Route::put('/messages/{message}/read', [MessageController::class, 'markAsRead']);
    
    // Notification routes
    Route::get('/notifications', [NotificationController::class, 'index']);
    Route::put('/notifications/{notification}/read', [NotificationController::class, 'markAsRead']);
    Route::put('/notifications/read-all', [NotificationController::class, 'markAllAsRead']);
});

// Admin routes
Route::middleware(['auth:sanctum', 'role:admin'])->group(function () {
    Route::apiResource('admin/departments', DepartmentController::class);
    Route::apiResource('admin/services', ServiceController::class);
    Route::apiResource('admin/announcements', AnnouncementController::class);
    Route::apiResource('admin/users', UserController::class);
    Route::get('/admin/analytics', [\App\Http\Controllers\Api\Admin\AnalyticsController::class, 'index']);
});

// Staff routes
Route::middleware(['auth:sanctum', 'role:staff|admin'])->group(function () {
    Route::get('/staff/concerns', [ConcernController::class, 'staffIndex']);
    Route::put('/staff/concerns/{concern}/assign', [ConcernController::class, 'assignToStaff']);
    Route::post('/staff/concerns/{concern}/response', [ConcernController::class, 'staffResponse']);
});
