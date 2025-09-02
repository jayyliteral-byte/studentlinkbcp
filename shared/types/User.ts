// Shared User Types for StudentLink
export interface User {
  id: string;
  email: string;
  firstName: string;
  lastName: string;
  role: UserRole;
  department?: string;
  studentId?: string;
  phoneNumber?: string;
  profileImage?: string;
  isActive: boolean;
  createdAt: Date;
  updatedAt: Date;
}

export enum UserRole {
  STUDENT = 'student',
  STAFF = 'staff',
  ADMIN = 'admin',
  FACULTY = 'faculty'
}

export interface UserProfile {
  id: string;
  userId: string;
  bio?: string;
  academicYear?: string;
  course?: string;
  gpa?: number;
  units?: number;
  status: StudentStatus;
}

export enum StudentStatus {
  ACTIVE = 'active',
  INACTIVE = 'inactive',
  GRADUATED = 'graduated',
  SUSPENDED = 'suspended'
}
