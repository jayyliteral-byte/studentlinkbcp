<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Concern;
use App\Models\ConcernMessage;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\Auth;

class ConcernController extends Controller
{
    /**
     * Display a listing of concerns.
     */
    public function index(Request $request): JsonResponse
    {
        $user = Auth::user();
        $query = Concern::with(['department', 'student', 'assignedStaff', 'latestMessage']);

        // Students can only see their own concerns
        if ($user->isStudent()) {
            $query->where('student_id', $user->id);
        }

        // Staff can see concerns assigned to them or their department
        if ($user->isStaff() && !$user->isAdmin()) {
            $query->where(function ($q) use ($user) {
                $q->where('assigned_staff_id', $user->id)
                  ->orWhereHas('department', function ($deptQuery) use ($user) {
                      $deptQuery->where('name', $user->department);
                  });
            });
        }

        // Filter by status
        if ($request->has('status')) {
            $query->where('status', $request->status);
        }

        // Filter by priority
        if ($request->has('priority')) {
            $query->where('priority', $request->priority);
        }

        // Filter by category
        if ($request->has('category')) {
            $query->where('category', $request->category);
        }

        // Filter by department
        if ($request->has('department_id')) {
            $query->where('department_id', $request->department_id);
        }

        // Search functionality
        if ($request->has('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('title', 'like', "%{$search}%")
                  ->orWhere('description', 'like', "%{$search}%");
            });
        }

        $concerns = $query->orderBy('created_at', 'desc')->paginate(15);

        return response()->json([
            'success' => true,
            'data' => $concerns,
            'message' => 'Concerns retrieved successfully'
        ]);
    }

    /**
     * Store a newly created concern.
     */
    public function store(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'title' => 'required|string|max:255',
            'description' => 'required|string',
            'category' => 'required|in:academic,financial,personal,technical,facility,other',
            'priority' => 'sometimes|in:low,medium,high,urgent',
            'department_id' => 'required|exists:departments,id',
            'attachments' => 'nullable|array',
            'is_anonymous' => 'sometimes|boolean',
        ]);

        $validated['student_id'] = Auth::id();
        $validated['status'] = 'pending';

        $concern = Concern::create($validated);
        $concern->load(['department', 'student']);

        return response()->json([
            'success' => true,
            'data' => $concern,
            'message' => 'Concern submitted successfully'
        ], 201);
    }

    /**
     * Display the specified concern.
     */
    public function show(Concern $concern): JsonResponse
    {
        $user = Auth::user();

        // Check if user can view this concern
        if ($user->isStudent() && $concern->student_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized to view this concern'
            ], 403);
        }

        if ($user->isStaff() && !$user->isAdmin()) {
            $canView = $concern->assigned_staff_id === $user->id || 
                      $concern->department->name === $user->department;
            
            if (!$canView) {
                return response()->json([
                    'success' => false,
                    'message' => 'Unauthorized to view this concern'
                ], 403);
            }
        }

        $concern->load(['department', 'student', 'assignedStaff', 'messages.sender']);

        return response()->json([
            'success' => true,
            'data' => $concern,
            'message' => 'Concern retrieved successfully'
        ]);
    }

    /**
     * Update the specified concern.
     */
    public function update(Request $request, Concern $concern): JsonResponse
    {
        $user = Auth::user();

        // Only students can update their own concerns (limited fields)
        if ($user->isStudent() && $concern->student_id === $user->id) {
            $validated = $request->validate([
                'title' => 'sometimes|required|string|max:255',
                'description' => 'sometimes|required|string',
            ]);

            $concern->update($validated);
        } else {
            // Staff and admin can update more fields
            $validated = $request->validate([
                'title' => 'sometimes|required|string|max:255',
                'description' => 'sometimes|required|string',
                'category' => 'sometimes|in:academic,financial,personal,technical,facility,other',
                'priority' => 'sometimes|in:low,medium,high,urgent',
                'status' => 'sometimes|in:pending,in_progress,resolved,closed',
                'assigned_staff_id' => 'sometimes|nullable|exists:users,id',
            ]);

            $concern->update($validated);
        }

        $concern->load(['department', 'student', 'assignedStaff']);

        return response()->json([
            'success' => true,
            'data' => $concern,
            'message' => 'Concern updated successfully'
        ]);
    }

    /**
     * Remove the specified concern.
     */
    public function destroy(Concern $concern): JsonResponse
    {
        $user = Auth::user();

        // Only students can delete their own concerns, or admins can delete any
        if ($user->isStudent() && $concern->student_id !== $user->id) {
            return response()->json([
                'success' => false,
                'message' => 'Unauthorized to delete this concern'
            ], 403);
        }

        $concern->delete();

        return response()->json([
            'success' => true,
            'message' => 'Concern deleted successfully'
        ]);
    }

    /**
     * Add a message to a concern.
     */
    public function addMessage(Request $request, Concern $concern): JsonResponse
    {
        $validated = $request->validate([
            'message' => 'required|string',
            'attachments' => 'nullable|array',
            'is_internal' => 'sometimes|boolean',
        ]);

        $validated['concern_id'] = $concern->id;
        $validated['sender_id'] = Auth::id();
        $validated['sender_role'] = Auth::user()->role;

        $message = ConcernMessage::create($validated);
        $message->load('sender');

        return response()->json([
            'success' => true,
            'data' => $message,
            'message' => 'Message added successfully'
        ], 201);
    }

    /**
     * Update concern status.
     */
    public function updateStatus(Request $request, Concern $concern): JsonResponse
    {
        $validated = $request->validate([
            'status' => 'required|in:pending,in_progress,resolved,closed',
        ]);

        $concern->update($validated);

        if ($validated['status'] === 'resolved') {
            $concern->markAsResolved();
        }

        return response()->json([
            'success' => true,
            'data' => $concern,
            'message' => 'Concern status updated successfully'
        ]);
    }

    /**
     * Get concerns for staff dashboard.
     */
    public function staffIndex(Request $request): JsonResponse
    {
        $user = Auth::user();
        
        $query = Concern::with(['department', 'student', 'assignedStaff', 'latestMessage']);

        if (!$user->isAdmin()) {
            $query->where(function ($q) use ($user) {
                $q->where('assigned_staff_id', $user->id)
                  ->orWhereHas('department', function ($deptQuery) use ($user) {
                      $deptQuery->where('name', $user->department);
                  });
            });
        }

        $concerns = $query->orderBy('created_at', 'desc')->paginate(15);

        return response()->json([
            'success' => true,
            'data' => $concerns,
            'message' => 'Staff concerns retrieved successfully'
        ]);
    }
}
