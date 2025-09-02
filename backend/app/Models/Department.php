<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Department extends Model
{
    use HasFactory;

    /**
     * The attributes that are mass assignable.
     *
     * @var array<int, string>
     */
    protected $fillable = [
        'name',
        'description',
        'type',
        'location',
        'phone',
        'email',
        'office_hours',
        'services',
        'procedures',
        'is_active',
    ];

    /**
     * The attributes that should be cast.
     *
     * @var array<string, string>
     */
    protected $casts = [
        'services' => 'array',
        'procedures' => 'array',
        'is_active' => 'boolean',
    ];

    /**
     * Get the concerns for this department.
     */
    public function concerns()
    {
        return $this->hasMany(Concern::class);
    }

    /**
     * Get the announcements for this department.
     */
    public function announcements()
    {
        return $this->hasMany(Announcement::class);
    }

    /**
     * Get the staff members for this department.
     */
    public function staff()
    {
        return $this->hasMany(User::class, 'department', 'name')
            ->whereIn('role', ['staff', 'admin', 'faculty']);
    }

    /**
     * Scope a query to only include active departments.
     */
    public function scopeActive($query)
    {
        return $query->where('is_active', true);
    }

    /**
     * Scope a query to only include academic departments.
     */
    public function scopeAcademic($query)
    {
        return $query->where('type', 'academic');
    }

    /**
     * Scope a query to only include student services.
     */
    public function scopeStudentServices($query)
    {
        return $query->where('type', 'student_service');
    }

    /**
     * Get the contact information as an array.
     */
    public function getContactInfoAttribute(): array
    {
        return [
            'phone' => $this->phone,
            'email' => $this->email,
            'office_hours' => $this->office_hours,
            'location' => $this->location,
        ];
    }
}
