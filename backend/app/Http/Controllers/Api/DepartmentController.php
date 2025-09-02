<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Department;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;

class DepartmentController extends Controller
{
    /**
     * Display a listing of departments.
     */
    public function index(Request $request): JsonResponse
    {
        $query = Department::active();

        // Filter by type if provided
        if ($request->has('type')) {
            $query->where('type', $request->type);
        }

        // Search functionality
        if ($request->has('search')) {
            $search = $request->search;
            $query->where(function ($q) use ($search) {
                $q->where('name', 'like', "%{$search}%")
                  ->orWhere('description', 'like', "%{$search}%");
            });
        }

        $departments = $query->get();

        return response()->json([
            'success' => true,
            'data' => $departments,
            'message' => 'Departments retrieved successfully'
        ]);
    }

    /**
     * Display the specified department.
     */
    public function show(Department $department): JsonResponse
    {
        $department->load(['announcements' => function ($query) {
            $query->where('is_active', true)
                  ->where('published_at', '<=', now())
                  ->orderBy('published_at', 'desc');
        }]);

        return response()->json([
            'success' => true,
            'data' => $department,
            'message' => 'Department retrieved successfully'
        ]);
    }

    /**
     * Store a newly created department.
     */
    public function store(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'description' => 'required|string',
            'type' => 'required|in:academic,student_service,administrative',
            'location' => 'required|string|max:255',
            'phone' => 'required|string|max:20',
            'email' => 'required|email|max:255',
            'office_hours' => 'required|string|max:255',
            'services' => 'nullable|array',
            'procedures' => 'nullable|array',
        ]);

        $department = Department::create($validated);

        return response()->json([
            'success' => true,
            'data' => $department,
            'message' => 'Department created successfully'
        ], 201);
    }

    /**
     * Update the specified department.
     */
    public function update(Request $request, Department $department): JsonResponse
    {
        $validated = $request->validate([
            'name' => 'sometimes|required|string|max:255',
            'description' => 'sometimes|required|string',
            'type' => 'sometimes|required|in:academic,student_service,administrative',
            'location' => 'sometimes|required|string|max:255',
            'phone' => 'sometimes|required|string|max:20',
            'email' => 'sometimes|required|email|max:255',
            'office_hours' => 'sometimes|required|string|max:255',
            'services' => 'nullable|array',
            'procedures' => 'nullable|array',
            'is_active' => 'sometimes|boolean',
        ]);

        $department->update($validated);

        return response()->json([
            'success' => true,
            'data' => $department,
            'message' => 'Department updated successfully'
        ]);
    }

    /**
     * Remove the specified department.
     */
    public function destroy(Department $department): JsonResponse
    {
        $department->delete();

        return response()->json([
            'success' => true,
            'message' => 'Department deleted successfully'
        ]);
    }

    /**
     * Get academic departments only.
     */
    public function academic(): JsonResponse
    {
        $departments = Department::active()->academic()->get();

        return response()->json([
            'success' => true,
            'data' => $departments,
            'message' => 'Academic departments retrieved successfully'
        ]);
    }

    /**
     * Get student services only.
     */
    public function studentServices(): JsonResponse
    {
        $services = Department::active()->studentServices()->get();

        return response()->json([
            'success' => true,
            'data' => $services,
            'message' => 'Student services retrieved successfully'
        ]);
    }
}
