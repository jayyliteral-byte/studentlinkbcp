<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Services\ApiService;
use Illuminate\Support\Facades\Log;

class DashboardController extends Controller
{
    protected $apiService;

    public function __construct(ApiService $apiService)
    {
        $this->apiService = $apiService;
    }

    /**
     * Show dashboard
     */
    public function index()
    {
        try {
            // Get dashboard statistics
            $statsResponse = $this->apiService->getDashboardStats();
            
            if (!$statsResponse['success']) {
                Log::error('Failed to fetch dashboard stats', $statsResponse);
                $stats = $this->getDefaultStats();
            } else {
                $stats = $statsResponse['data']['data'] ?? $this->getDefaultStats();
            }

            // Get recent concerns
            $concernsResponse = $this->apiService->getConcerns(['limit' => 10]);
            $recentConcerns = $concernsResponse['success'] ? 
                ($concernsResponse['data']['data']['data'] ?? []) : [];

            // Get urgent announcements
            $announcementsResponse = $this->apiService->getAnnouncements(['priority' => 'urgent', 'limit' => 5]);
            $urgentAnnouncements = $announcementsResponse['success'] ? 
                ($announcementsResponse['data']['data']['data'] ?? []) : [];

            return view('dashboard.index', compact('stats', 'recentConcerns', 'urgentAnnouncements'));
        } catch (\Exception $e) {
            Log::error('Dashboard error', ['error' => $e->getMessage()]);
            
            return view('dashboard.index', [
                'stats' => $this->getDefaultStats(),
                'recentConcerns' => [],
                'urgentAnnouncements' => [],
                'error' => 'Failed to load dashboard data'
            ]);
        }
    }

    /**
     * Get default statistics when API is unavailable
     */
    private function getDefaultStats()
    {
        return [
            'total_users' => 0,
            'total_concerns' => 0,
            'resolved_concerns' => 0,
            'pending_concerns' => 0,
            'total_departments' => 0,
            'active_announcements' => 0,
        ];
    }

    /**
     * Show analytics page
     */
    public function analytics(Request $request)
    {
        try {
            $filters = $request->only(['date_from', 'date_to', 'department_id']);
            
            $analyticsResponse = $this->apiService->getAnalytics($filters);
            
            if (!$analyticsResponse['success']) {
                Log::error('Failed to fetch analytics', $analyticsResponse);
                $analytics = $this->getDefaultAnalytics();
            } else {
                $analytics = $analyticsResponse['data']['data'] ?? $this->getDefaultAnalytics();
            }

            // Get departments for filter dropdown
            $departmentsResponse = $this->apiService->getDepartments();
            $departments = $departmentsResponse['success'] ? 
                ($departmentsResponse['data']['data'] ?? []) : [];

            return view('dashboard.analytics', compact('analytics', 'departments', 'filters'));
        } catch (\Exception $e) {
            Log::error('Analytics error', ['error' => $e->getMessage()]);
            
            return view('dashboard.analytics', [
                'analytics' => $this->getDefaultAnalytics(),
                'departments' => [],
                'filters' => [],
                'error' => 'Failed to load analytics data'
            ]);
        }
    }

    /**
     * Get default analytics when API is unavailable
     */
    private function getDefaultAnalytics()
    {
        return [
            'concerns_by_status' => [
                'pending' => 0,
                'in_progress' => 0,
                'resolved' => 0,
                'closed' => 0,
            ],
            'concerns_by_priority' => [
                'low' => 0,
                'medium' => 0,
                'high' => 0,
                'urgent' => 0,
            ],
            'concerns_by_department' => [],
            'response_times' => [],
            'user_activity' => [],
        ];
    }
}
