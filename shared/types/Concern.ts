// Shared Concern Types for StudentLink
export interface Concern {
  id: string;
  title: string;
  description: string;
  category: ConcernCategory;
  priority: ConcernPriority;
  status: ConcernStatus;
  department: string;
  studentId: string;
  staffId?: string;
  attachments?: string[];
  isAnonymous: boolean;
  createdAt: Date;
  updatedAt: Date;
  resolvedAt?: Date;
}

export enum ConcernCategory {
  ACADEMIC = 'academic',
  FINANCIAL = 'financial',
  PERSONAL = 'personal',
  TECHNICAL = 'technical',
  FACILITY = 'facility',
  OTHER = 'other'
}

export enum ConcernPriority {
  LOW = 'low',
  MEDIUM = 'medium',
  HIGH = 'high',
  URGENT = 'urgent'
}

export enum ConcernStatus {
  PENDING = 'pending',
  IN_PROGRESS = 'in_progress',
  RESOLVED = 'resolved',
  CLOSED = 'closed'
}

export interface ConcernMessage {
  id: string;
  concernId: string;
  senderId: string;
  senderRole: string;
  message: string;
  attachments?: string[];
  isInternal: boolean;
  createdAt: Date;
}
