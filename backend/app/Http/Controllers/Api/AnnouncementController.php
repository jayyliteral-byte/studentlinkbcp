<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Announcement;
use App\Models\Department;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\Auth;

class AnnouncementController extends Controller
{
    /**
     * Display a listing of announcements.
     */
    public function index(Request $request): JsonResponse
    {
        $query = Announcement::with('department')
            ->where('is_active', true)
            ->where('published_at', '<=', now());

        // Filter by department
        if ($request->has('department_id')) {
            $query->where('department_id', $request->department_id);
        }

        // Filter by priority
        if ($request->has('priority')) {
            $query->where('priority', $request->priority);
        }

        // Filter by target audience
        if ($request->has('target_audience')) {
            $query->whereJsonContains('target_audience', $request->target_audience);
        }

        // Search functionality
        if ($request->has('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('title', 'like', "%{$search}%")
                  ->orWhere('content', 'like', "%{$search}%");
            });
        }

        // Filter expired announcements
        if (!$request->boolean('include_expired', false)) {
            $query->where(function ($q) {
                $q->whereNull('expires_at')
                  ->orWhere('expires_at', '>', now());
            });
        }

        $announcements = $query->orderBy('published_at', 'desc')->paginate(15);

        return response()->json([
            'success' => true,
            'data' => $announcements,
            'message' => 'Announcements retrieved successfully'
        ]);
    }

    /**
     * Store a newly created announcement.
     */
    public function store(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'title' => 'required|string|max:255',
            'content' => 'required|string',
            'department_id' => 'required|exists:departments,id',
            'priority' => 'sometimes|in:low,medium,high,urgent',
            'target_audience' => 'nullable|array',
            'published_at' => 'sometimes|date',
            'expires_at' => 'nullable|date|after:published_at',
        ]);

        $validated['published_at'] = $validated['published_at'] ?? now();
        $validated['is_active'] = true;

        $announcement = Announcement::create($validated);
        $announcement->load('department');

        return response()->json([
            'success' => true,
            'data' => $announcement,
            'message' => 'Announcement created successfully'
        ], 201);
    }

    /**
     * Display the specified announcement.
     */
    public function show(Announcement $announcement): JsonResponse
    {
        $announcement->load('department');

        return response()->json([
            'success' => true,
            'data' => $announcement,
            'message' => 'Announcement retrieved successfully'
        ]);
    }

    /**
     * Update the specified announcement.
     */
    public function update(Request $request, Announcement $announcement): JsonResponse
    {
        $validated = $request->validate([
            'title' => 'sometimes|required|string|max:255',
            'content' => 'sometimes|required|string',
            'department_id' => 'sometimes|required|exists:departments,id',
            'priority' => 'sometimes|in:low,medium,high,urgent',
            'target_audience' => 'nullable|array',
            'is_active' => 'sometimes|boolean',
            'published_at' => 'sometimes|date',
            'expires_at' => 'nullable|date|after:published_at',
        ]);

        $announcement->update($validated);
        $announcement->load('department');

        return response()->json([
            'success' => true,
            'data' => $announcement,
            'message' => 'Announcement updated successfully'
        ]);
    }

    /**
     * Remove the specified announcement.
     */
    public function destroy(Announcement $announcement): JsonResponse
    {
        $announcement->delete();

        return response()->json([
            'success' => true,
            'message' => 'Announcement deleted successfully'
        ]);
    }

    /**
     * Get announcements by department.
     */
    public function byDepartment(Department $department): JsonResponse
    {
        $announcements = $department->announcements()
            ->where('is_active', true)
            ->where('published_at', '<=', now())
            ->where(function ($q) {
                $q->whereNull('expires_at')
                  ->orWhere('expires_at', '>', now());
            })
            ->orderBy('published_at', 'desc')
            ->get();

        return response()->json([
            'success' => true,
            'data' => $announcements,
            'message' => 'Department announcements retrieved successfully'
        ]);
    }

    /**
     * Get urgent announcements.
     */
    public function urgent(): JsonResponse
    {
        $announcements = Announcement::with('department')
            ->where('is_active', true)
            ->where('priority', 'urgent')
            ->where('published_at', '<=', now())
            ->where(function ($q) {
                $q->whereNull('expires_at')
                  ->orWhere('expires_at', '>', now());
            })
            ->orderBy('published_at', 'desc')
            ->get();

        return response()->json([
            'success' => true,
            'data' => $announcements,
            'message' => 'Urgent announcements retrieved successfully'
        ]);
    }

    /**
     * Get recent announcements.
     */
    public function recent(Request $request): JsonResponse
    {
        $limit = $request->get('limit', 10);
        
        $announcements = Announcement::with('department')
            ->where('is_active', true)
            ->where('published_at', '<=', now())
            ->where(function ($q) {
                $q->whereNull('expires_at')
                  ->orWhere('expires_at', '>', now());
            })
            ->orderBy('published_at', 'desc')
            ->limit($limit)
            ->get();

        return response()->json([
            'success' => true,
            'data' => $announcements,
            'message' => 'Recent announcements retrieved successfully'
        ]);
    }
}
