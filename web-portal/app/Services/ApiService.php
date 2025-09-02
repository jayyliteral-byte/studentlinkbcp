<?php

namespace App\Services;

use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

class ApiService
{
    protected $baseUrl;
    protected $timeout;

    public function __construct()
    {
        $this->baseUrl = config('app.api_url', 'http://localhost:8000/api');
        $this->timeout = config('app.api_timeout', 30);
    }

    /**
     * Make HTTP request to API
     */
    protected function makeRequest(string $method, string $endpoint, array $data = [], array $headers = [])
    {
        try {
            $url = $this->baseUrl . '/' . ltrim($endpoint, '/');
            
            $defaultHeaders = [
                'Accept' => 'application/json',
                'Content-Type' => 'application/json',
            ];

            $headers = array_merge($defaultHeaders, $headers);

            $response = Http::timeout($this->timeout)
                ->withHeaders($headers)
                ->$method($url, $data);

            if ($response->successful()) {
                return [
                    'success' => true,
                    'data' => $response->json(),
                    'status' => $response->status(),
                ];
            } else {
                Log::error('API Request Failed', [
                    'method' => $method,
                    'url' => $url,
                    'status' => $response->status(),
                    'response' => $response->body(),
                ]);

                return [
                    'success' => false,
                    'error' => $response->json('message', 'API request failed'),
                    'status' => $response->status(),
                ];
            }
        } catch (\Exception $e) {
            Log::error('API Request Exception', [
                'method' => $method,
                'endpoint' => $endpoint,
                'error' => $e->getMessage(),
            ]);

            return [
                'success' => false,
                'error' => 'Network error: ' . $e->getMessage(),
                'status' => 500,
            ];
        }
    }

    /**
     * Get authentication headers
     */
    protected function getAuthHeaders(): array
    {
        $token = session('api_token');
        
        if (!$token) {
            return [];
        }

        return [
            'Authorization' => 'Bearer ' . $token,
        ];
    }

    // ==================== AUTHENTICATION ====================

    /**
     * Login with credentials
     */
    public function login(array $credentials)
    {
        return $this->makeRequest('post', 'auth/login', $credentials);
    }

    /**
     * Logout user
     */
    public function logout()
    {
        $response = $this->makeRequest('post', 'auth/logout', [], $this->getAuthHeaders());
        
        if ($response['success']) {
            session()->forget('api_token');
        }
        
        return $response;
    }

    /**
     * Get current user
     */
    public function getCurrentUser()
    {
        return $this->makeRequest('get', 'user', [], $this->getAuthHeaders());
    }

    // ==================== DEPARTMENTS ====================

    /**
     * Get all departments
     */
    public function getDepartments(array $filters = [])
    {
        $queryString = http_build_query($filters);
        $endpoint = 'departments' . ($queryString ? '?' . $queryString : '');
        
        return $this->makeRequest('get', $endpoint, [], $this->getAuthHeaders());
    }

    /**
     * Get specific department
     */
    public function getDepartment(int $id)
    {
        return $this->makeRequest('get', "departments/{$id}", [], $this->getAuthHeaders());
    }

    /**
     * Create department
     */
    public function createDepartment(array $data)
    {
        return $this->makeRequest('post', 'departments', $data, $this->getAuthHeaders());
    }

    /**
     * Update department
     */
    public function updateDepartment(int $id, array $data)
    {
        return $this->makeRequest('put', "departments/{$id}", $data, $this->getAuthHeaders());
    }

    /**
     * Delete department
     */
    public function deleteDepartment(int $id)
    {
        return $this->makeRequest('delete', "departments/{$id}", [], $this->getAuthHeaders());
    }

    // ==================== CONCERNS ====================

    /**
     * Get all concerns
     */
    public function getConcerns(array $filters = [])
    {
        $queryString = http_build_query($filters);
        $endpoint = 'concerns' . ($queryString ? '?' . $queryString : '');
        
        return $this->makeRequest('get', $endpoint, [], $this->getAuthHeaders());
    }

    /**
     * Get specific concern
     */
    public function getConcern(int $id)
    {
        return $this->makeRequest('get', "concerns/{$id}", [], $this->getAuthHeaders());
    }

    /**
     * Update concern status
     */
    public function updateConcernStatus(int $id, string $status)
    {
        return $this->makeRequest('put', "concerns/{$id}/status", ['status' => $status], $this->getAuthHeaders());
    }

    /**
     * Assign concern to staff
     */
    public function assignConcern(int $id, int $staffId)
    {
        return $this->makeRequest('put', "concerns/{$id}/assign", ['staff_id' => $staffId], $this->getAuthHeaders());
    }

    /**
     * Add message to concern
     */
    public function addConcernMessage(int $id, array $data)
    {
        return $this->makeRequest('post', "concerns/{$id}/messages", $data, $this->getAuthHeaders());
    }

    // ==================== USERS ====================

    /**
     * Get all users
     */
    public function getUsers(array $filters = [])
    {
        $queryString = http_build_query($filters);
        $endpoint = 'users' . ($queryString ? '?' . $queryString : '');
        
        return $this->makeRequest('get', $endpoint, [], $this->getAuthHeaders());
    }

    /**
     * Get specific user
     */
    public function getUser(int $id)
    {
        return $this->makeRequest('get', "users/{$id}", [], $this->getAuthHeaders());
    }

    /**
     * Create user
     */
    public function createUser(array $data)
    {
        return $this->makeRequest('post', 'users', $data, $this->getAuthHeaders());
    }

    /**
     * Update user
     */
    public function updateUser(int $id, array $data)
    {
        return $this->makeRequest('put', "users/{$id}", $data, $this->getAuthHeaders());
    }

    /**
     * Delete user
     */
    public function deleteUser(int $id)
    {
        return $this->makeRequest('delete', "users/{$id}", [], $this->getAuthHeaders());
    }

    // ==================== ANNOUNCEMENTS ====================

    /**
     * Get all announcements
     */
    public function getAnnouncements(array $filters = [])
    {
        $queryString = http_build_query($filters);
        $endpoint = 'announcements' . ($queryString ? '?' . $queryString : '');
        
        return $this->makeRequest('get', $endpoint, [], $this->getAuthHeaders());
    }

    /**
     * Get specific announcement
     */
    public function getAnnouncement(int $id)
    {
        return $this->makeRequest('get', "announcements/{$id}", [], $this->getAuthHeaders());
    }

    /**
     * Create announcement
     */
    public function createAnnouncement(array $data)
    {
        return $this->makeRequest('post', 'announcements', $data, $this->getAuthHeaders());
    }

    /**
     * Update announcement
     */
    public function updateAnnouncement(int $id, array $data)
    {
        return $this->makeRequest('put', "announcements/{$id}", $data, $this->getAuthHeaders());
    }

    /**
     * Delete announcement
     */
    public function deleteAnnouncement(int $id)
    {
        return $this->makeRequest('delete', "announcements/{$id}", [], $this->getAuthHeaders());
    }

    // ==================== ANALYTICS ====================

    /**
     * Get analytics data
     */
    public function getAnalytics(array $filters = [])
    {
        $queryString = http_build_query($filters);
        $endpoint = 'analytics' . ($queryString ? '?' . $queryString : '');
        
        return $this->makeRequest('get', $endpoint, [], $this->getAuthHeaders());
    }

    /**
     * Get dashboard statistics
     */
    public function getDashboardStats()
    {
        return $this->makeRequest('get', 'analytics/dashboard', [], $this->getAuthHeaders());
    }

    // ==================== UTILITY METHODS ====================

    /**
     * Check API connectivity
     */
    public function checkConnectivity()
    {
        try {
            $response = Http::timeout(5)->get($this->baseUrl . '/health');
            return $response->successful();
        } catch (\Exception $e) {
            return false;
        }
    }

    /**
     * Set API token
     */
    public function setToken(string $token)
    {
        session(['api_token' => $token]);
    }

    /**
     * Get API token
     */
    public function getToken(): ?string
    {
        return session('api_token');
    }

    /**
     * Clear API token
     */
    public function clearToken()
    {
        session()->forget('api_token');
    }

    /**
     * Check if user is authenticated
     */
    public function isAuthenticated(): bool
    {
        return !empty($this->getToken());
    }
}
