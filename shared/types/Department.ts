// Shared Department and Service Types for StudentLink
export interface Department {
  id: string;
  name: string;
  description: string;
  type: DepartmentType;
  location: string;
  contactInfo: ContactInfo;
  staff: StaffMember[];
  services: string[];
  procedures: string[];
  announcements: Announcement[];
  isActive: boolean;
  createdAt: Date;
  updatedAt: Date;
}

export enum DepartmentType {
  ACADEMIC = 'academic',
  STUDENT_SERVICE = 'student_service',
  ADMINISTRATIVE = 'administrative'
}

export interface ContactInfo {
  phone: string;
  email: string;
  officeHours: string;
  location: string;
}

export interface StaffMember {
  id: string;
  name: string;
  position: string;
  email: string;
  phone?: string;
  isActive: boolean;
}

export interface Announcement {
  id: string;
  title: string;
  content: string;
  departmentId: string;
  priority: AnnouncementPriority;
  targetAudience: string[];
  isActive: boolean;
  publishedAt: Date;
  expiresAt?: Date;
  createdAt: Date;
  updatedAt: Date;
}

export enum AnnouncementPriority {
  LOW = 'low',
  MEDIUM = 'medium',
  HIGH = 'high',
  URGENT = 'urgent'
}
