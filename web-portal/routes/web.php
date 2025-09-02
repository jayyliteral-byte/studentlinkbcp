<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Web\Admin\DashboardController;
use App\Http\Controllers\Web\Admin\DepartmentController;
use App\Http\Controllers\Web\Admin\ServiceController;
use App\Http\Controllers\Web\Admin\ConcernController;
use App\Http\Controllers\Web\Admin\AnnouncementController;
use App\Http\Controllers\Web\Admin\UserController;
use App\Http\Controllers\Web\Staff\StaffDashboardController;
use App\Http\Controllers\Web\Staff\StaffConcernController;
use App\Http\Controllers\Web\Auth\LoginController;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "web" middleware group. Make something great!
|
*/

// Authentication routes
Route::get('/login', [LoginController::class, 'showLoginForm'])->name('login');
Route::post('/login', [LoginController::class, 'login']);
Route::post('/logout', [LoginController::class, 'logout'])->name('logout');

// Admin routes
Route::middleware(['auth', 'role:admin'])->prefix('admin')->name('admin.')->group(function () {
    Route::get('/', [DashboardController::class, 'index'])->name('dashboard');
    
    // Department management
    Route::resource('departments', DepartmentController::class);
    
    // Service management
    Route::resource('services', ServiceController::class);
    
    // Concern management
    Route::resource('concerns', ConcernController::class);
    Route::put('concerns/{concern}/assign', [ConcernController::class, 'assign'])->name('concerns.assign');
    Route::put('concerns/{concern}/status', [ConcernController::class, 'updateStatus'])->name('concerns.status');
    
    // Announcement management
    Route::resource('announcements', AnnouncementController::class);
    
    // User management
    Route::resource('users', UserController::class);
    Route::put('users/{user}/role', [UserController::class, 'updateRole'])->name('users.role');
    
    // Analytics
    Route::get('analytics', [DashboardController::class, 'analytics'])->name('analytics');
});

// Staff routes
Route::middleware(['auth', 'role:staff|admin'])->prefix('staff')->name('staff.')->group(function () {
    Route::get('/', [StaffDashboardController::class, 'index'])->name('dashboard');
    
    // Concern management for staff
    Route::get('concerns', [StaffConcernController::class, 'index'])->name('concerns.index');
    Route::get('concerns/{concern}', [StaffConcernController::class, 'show'])->name('concerns.show');
    Route::put('concerns/{concern}/status', [StaffConcernController::class, 'updateStatus'])->name('concerns.status');
    Route::post('concerns/{concern}/response', [StaffConcernController::class, 'addResponse'])->name('concerns.response');
});

// Redirect root to appropriate dashboard
Route::get('/', function () {
    if (auth()->check()) {
        $user = auth()->user();
        if ($user->isAdmin()) {
            return redirect()->route('admin.dashboard');
        } elseif ($user->isStaff()) {
            return redirect()->route('staff.dashboard');
        }
    }
    return redirect()->route('login');
});
