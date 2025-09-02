<?php

namespace Tests\Feature;

use Tests\TestCase;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Foundation\Testing\WithFaker;
use App\Models\User;
use App\Models\Department;
use App\Models\Concern;
use App\Models\Announcement;

class ApiIntegrationTest extends TestCase
{
    use RefreshDatabase, WithFaker;

    protected $user;
    protected $token;

    protected function setUp(): void
    {
        parent::setUp();
        
        // Create test user and get token
        $this->user = User::factory()->create([
            'email' => 'test@bestlink.edu.ph',
            'role' => 'student',
        ]);
        
        $this->token = $this->user->createToken('test-token')->plainTextToken;
    }

    /**
     * Test API health endpoint
     */
    public function test_api_health_endpoint()
    {
        $response = $this->getJson('/api/health');
        
        $response->assertStatus(200)
                ->assertJson(['status' => 'ok']);
    }

    /**
     * Test authentication endpoints
     */
    public function test_authentication_endpoints()
    {
        // Test login endpoint
        $response = $this->postJson('/api/auth/login', [
            'firebase_token' => 'test-firebase-token'
        ]);
        
        $response->assertStatus(200)
                ->assertJsonStructure([
                    'success',
                    'data' => [
                        'user',
                        'token',
                        'token_type'
                    ],
                    'message'
                ]);

        // Test logout endpoint
        $response = $this->postJson('/api/auth/logout', [], [
            'Authorization' => 'Bearer ' . $this->token
        ]);
        
        $response->assertStatus(200);
    }

    /**
     * Test departments endpoints
     */
    public function test_departments_endpoints()
    {
        // Create test departments
        $academicDept = Department::factory()->create(['type' => 'academic']);
        $serviceDept = Department::factory()->create(['type' => 'student_service']);

        // Test get all departments
        $response = $this->getJson('/api/departments');
        
        $response->assertStatus(200)
                ->assertJsonStructure([
                    'success',
                    'data' => [
                        '*' => [
                            'id',
                            'name',
                            'description',
                            'type',
                            'location',
                            'phone',
                            'email',
                            'office_hours',
                            'services',
                            'procedures'
                        ]
                    ],
                    'message'
                ]);

        // Test get departments by type
        $response = $this->getJson('/api/departments?type=academic');
        
        $response->assertStatus(200);
        $data = $response->json('data');
        $this->assertTrue(collect($data)->every(fn($dept) => $dept['type'] === 'academic'));

        // Test get specific department
        $response = $this->getJson("/api/departments/{$academicDept->id}");
        
        $response->assertStatus(200)
                ->assertJson([
                    'success' => true,
                    'data' => [
                        'id' => $academicDept->id,
                        'name' => $academicDept->name,
                    ]
                ]);
    }

    /**
     * Test concerns endpoints
     */
    public function test_concerns_endpoints()
    {
        $department = Department::factory()->create();
        
        // Create test concern
        $concern = Concern::factory()->create([
            'student_id' => $this->user->id,
            'department_id' => $department->id,
        ]);

        // Test get user concerns
        $response = $this->getJson('/api/concerns', [
            'Authorization' => 'Bearer ' . $this->token
        ]);
        
        $response->assertStatus(200)
                ->assertJsonStructure([
                    'success',
                    'data' => [
                        'data' => [
                            '*' => [
                                'id',
                                'title',
                                'description',
                                'category',
                                'priority',
                                'status',
                                'department_id',
                                'student_id',
                                'created_at',
                                'updated_at'
                            ]
                        ],
                        'current_page',
                        'last_page',
                        'per_page',
                        'total'
                    ],
                    'message'
                ]);

        // Test create concern
        $concernData = [
            'title' => 'Test Concern',
            'description' => 'This is a test concern',
            'category' => 'academic',
            'priority' => 'medium',
            'department_id' => $department->id,
        ];

        $response = $this->postJson('/api/concerns', $concernData, [
            'Authorization' => 'Bearer ' . $this->token
        ]);
        
        $response->assertStatus(201)
                ->assertJsonStructure([
                    'success',
                    'data' => [
                        'id',
                        'title',
                        'description',
                        'category',
                        'priority',
                        'status',
                        'department_id',
                        'student_id'
                    ],
                    'message'
                ]);

        // Test get specific concern
        $response = $this->getJson("/api/concerns/{$concern->id}", [
            'Authorization' => 'Bearer ' . $this->token
        ]);
        
        $response->assertStatus(200)
                ->assertJson([
                    'success' => true,
                    'data' => [
                        'id' => $concern->id,
                        'title' => $concern->title,
                    ]
                ]);
    }

    /**
     * Test announcements endpoints
     */
    public function test_announcements_endpoints()
    {
        $department = Department::factory()->create();
        
        // Create test announcement
        $announcement = Announcement::factory()->create([
            'department_id' => $department->id,
        ]);

        // Test get announcements
        $response = $this->getJson('/api/announcements');
        
        $response->assertStatus(200)
                ->assertJsonStructure([
                    'success',
                    'data' => [
                        'data' => [
                            '*' => [
                                'id',
                                'title',
                                'content',
                                'priority',
                                'target_audience',
                                'is_active',
                                'published_at',
                                'expires_at',
                                'created_at'
                            ]
                        ],
                        'current_page',
                        'last_page',
                        'per_page',
                        'total'
                    ],
                    'message'
                ]);

        // Test get urgent announcements
        $response = $this->getJson('/api/announcements/urgent');
        
        $response->assertStatus(200)
                ->assertJsonStructure([
                    'success',
                    'data' => [
                        '*' => [
                            'id',
                            'title',
                            'content',
                            'priority'
                        ]
                    ],
                    'message'
                ]);
    }

    /**
     * Test user profile endpoints
     */
    public function test_user_profile_endpoints()
    {
        // Test get current user
        $response = $this->getJson('/api/user', [
            'Authorization' => 'Bearer ' . $this->token
        ]);
        
        $response->assertStatus(200)
                ->assertJsonStructure([
                    'success',
                    'data' => [
                        'id',
                        'email',
                        'first_name',
                        'last_name',
                        'role',
                        'student_id',
                        'department',
                        'is_active',
                        'created_at',
                        'updated_at'
                    ],
                    'message'
                ]);

        // Test update user profile
        $updateData = [
            'first_name' => 'Updated',
            'last_name' => 'Name',
            'phone_number' => '+639123456789',
        ];

        $response = $this->putJson('/api/user', $updateData, [
            'Authorization' => 'Bearer ' . $this->token
        ]);
        
        $response->assertStatus(200)
                ->assertJson([
                    'success' => true,
                    'data' => [
                        'first_name' => 'Updated',
                        'last_name' => 'Name',
                        'phone_number' => '+639123456789',
                    ]
                ]);
    }

    /**
     * Test error handling
     */
    public function test_error_handling()
    {
        // Test 404 error
        $response = $this->getJson('/api/departments/99999');
        
        $response->assertStatus(404)
                ->assertJson([
                    'success' => false,
                    'message' => 'Department not found'
                ]);

        // Test 401 error (unauthorized)
        $response = $this->getJson('/api/concerns');
        
        $response->assertStatus(401)
                ->assertJson([
                    'success' => false,
                    'message' => 'Unauthenticated'
                ]);

        // Test 422 error (validation)
        $response = $this->postJson('/api/concerns', [
            'title' => '', // Invalid: empty title
            'description' => 'Test description',
            'category' => 'invalid_category', // Invalid category
            'priority' => 'medium',
            'department_id' => 1,
        ], [
            'Authorization' => 'Bearer ' . $this->token
        ]);
        
        $response->assertStatus(422)
                ->assertJsonStructure([
                    'success',
                    'message',
                    'errors'
                ]);
    }

    /**
     * Test pagination
     */
    public function test_pagination()
    {
        // Create multiple departments
        Department::factory()->count(25)->create();

        // Test first page
        $response = $this->getJson('/api/departments?page=1&per_page=10');
        
        $response->assertStatus(200);
        $data = $response->json('data');
        
        $this->assertEquals(1, $data['current_page']);
        $this->assertEquals(10, $data['per_page']);
        $this->assertEquals(25, $data['total']);
        $this->assertEquals(3, $data['last_page']);
        $this->assertCount(10, $data['data']);

        // Test second page
        $response = $this->getJson('/api/departments?page=2&per_page=10');
        
        $response->assertStatus(200);
        $data = $response->json('data');
        
        $this->assertEquals(2, $data['current_page']);
        $this->assertCount(10, $data['data']);
    }

    /**
     * Test search functionality
     */
    public function test_search_functionality()
    {
        // Create departments with specific names
        Department::factory()->create(['name' => 'Information Technology']);
        Department::factory()->create(['name' => 'Computer Science']);
        Department::factory()->create(['name' => 'Business Administration']);

        // Test search
        $response = $this->getJson('/api/departments?search=Technology');
        
        $response->assertStatus(200);
        $data = $response->json('data');
        
        $this->assertTrue(collect($data)->contains('name', 'Information Technology'));
        $this->assertFalse(collect($data)->contains('name', 'Business Administration'));
    }

    /**
     * Test filtering
     */
    public function test_filtering()
    {
        // Create departments of different types
        Department::factory()->create(['type' => 'academic']);
        Department::factory()->create(['type' => 'academic']);
        Department::factory()->create(['type' => 'student_service']);

        // Test filter by type
        $response = $this->getJson('/api/departments?type=academic');
        
        $response->assertStatus(200);
        $data = $response->json('data');
        
        $this->assertTrue(collect($data)->every(fn($dept) => $dept['type'] === 'academic'));
    }
}
