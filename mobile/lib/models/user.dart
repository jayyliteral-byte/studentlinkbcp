class User {
  final int id;
  final String firebaseUid;
  final String email;
  final String firstName;
  final String lastName;
  final String? phoneNumber;
  final String? profileImage;
  final String role;
  final String? studentId;
  final String? department;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<Concern>? concerns;

  User({
    required this.id,
    required this.firebaseUid,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.phoneNumber,
    this.profileImage,
    required this.role,
    this.studentId,
    this.department,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
    this.concerns,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      firebaseUid: json['firebase_uid'],
      email: json['email'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      phoneNumber: json['phone_number'],
      profileImage: json['profile_image'],
      role: json['role'],
      studentId: json['student_id'],
      department: json['department'],
      isActive: json['is_active'] ?? true,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      concerns: json['concerns'] != null
          ? (json['concerns'] as List)
              .map((c) => Concern.fromJson(c))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firebase_uid': firebaseUid,
      'email': email,
      'first_name': firstName,
      'last_name': lastName,
      'phone_number': phoneNumber,
      'profile_image': profileImage,
      'role': role,
      'student_id': studentId,
      'department': department,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'concerns': concerns?.map((c) => c.toJson()).toList(),
    };
  }

  String get fullName => '$firstName $lastName';
  
  bool get isStudent => role == 'student';
  bool get isStaff => role == 'staff';
  bool get isAdmin => role == 'admin';

  User copyWith({
    int? id,
    String? firebaseUid,
    String? email,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? profileImage,
    String? role,
    String? studentId,
    String? department,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<Concern>? concerns,
  }) {
    return User(
      id: id ?? this.id,
      firebaseUid: firebaseUid ?? this.firebaseUid,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImage: profileImage ?? this.profileImage,
      role: role ?? this.role,
      studentId: studentId ?? this.studentId,
      department: department ?? this.department,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      concerns: concerns ?? this.concerns,
    );
  }

  @override
  String toString() {
    return 'User(id: $id, email: $email, name: $fullName, role: $role)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

// Import Concern model (will be defined in concern.dart)
class Concern {
  final int id;
  final String title;
  final String description;
  final String category;
  final String priority;
  final String status;
  final int departmentId;
  final int studentId;
  final int? assignedStaffId;
  final bool isAnonymous;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Department? department;
  final User? student;
  final User? assignedStaff;
  final List<ConcernMessage>? messages;

  Concern({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.priority,
    required this.status,
    required this.departmentId,
    required this.studentId,
    this.assignedStaffId,
    required this.isAnonymous,
    required this.createdAt,
    required this.updatedAt,
    this.department,
    this.student,
    this.assignedStaff,
    this.messages,
  });

  factory Concern.fromJson(Map<String, dynamic> json) {
    return Concern(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      category: json['category'],
      priority: json['priority'],
      status: json['status'],
      departmentId: json['department_id'],
      studentId: json['student_id'],
      assignedStaffId: json['assigned_staff_id'],
      isAnonymous: json['is_anonymous'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      department: json['department'] != null
          ? Department.fromJson(json['department'])
          : null,
      student: json['student'] != null
          ? User.fromJson(json['student'])
          : null,
      assignedStaff: json['assigned_staff'] != null
          ? User.fromJson(json['assigned_staff'])
          : null,
      messages: json['messages'] != null
          ? (json['messages'] as List)
              .map((m) => ConcernMessage.fromJson(m))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'priority': priority,
      'status': status,
      'department_id': departmentId,
      'student_id': studentId,
      'assigned_staff_id': assignedStaffId,
      'is_anonymous': isAnonymous,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'department': department?.toJson(),
      'student': student?.toJson(),
      'assigned_staff': assignedStaff?.toJson(),
      'messages': messages?.map((m) => m.toJson()).toList(),
    };
  }

  bool get isPending => status == 'pending';
  bool get isInProgress => status == 'in_progress';
  bool get isResolved => status == 'resolved';
  bool get isClosed => status == 'closed';

  bool get isHighPriority => priority == 'high' || priority == 'urgent';
  bool get isUrgent => priority == 'urgent';

  @override
  String toString() {
    return 'Concern(id: $id, title: $title, status: $status, priority: $priority)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Concern && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

class ConcernMessage {
  final int id;
  final int concernId;
  final int userId;
  final String message;
  final List<String> attachments;
  final bool isInternal;
  final DateTime createdAt;
  final User? user;

  ConcernMessage({
    required this.id,
    required this.concernId,
    required this.userId,
    required this.message,
    this.attachments = const [],
    required this.isInternal,
    required this.createdAt,
    this.user,
  });

  factory ConcernMessage.fromJson(Map<String, dynamic> json) {
    return ConcernMessage(
      id: json['id'],
      concernId: json['concern_id'],
      userId: json['user_id'],
      message: json['message'],
      attachments: json['attachments'] != null
          ? List<String>.from(json['attachments'])
          : [],
      isInternal: json['is_internal'] ?? false,
      createdAt: DateTime.parse(json['created_at']),
      user: json['user'] != null
          ? User.fromJson(json['user'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'concern_id': concernId,
      'user_id': userId,
      'message': message,
      'attachments': attachments,
      'is_internal': isInternal,
      'created_at': createdAt.toIso8601String(),
      'user': user?.toJson(),
    };
  }

  @override
  String toString() {
    return 'ConcernMessage(id: $id, concernId: $concernId, message: ${message.substring(0, message.length > 50 ? 50 : message.length)}...)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ConcernMessage && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

// Import Department model (will be defined in department.dart)
class Department {
  final int id;
  final String name;
  final String description;
  final String type;
  final String? location;
  final String? phone;
  final String? email;
  final String? officeHours;
  final List<String> services;
  final List<String> procedures;
  final List<Announcement>? announcements;

  Department({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    this.location,
    this.phone,
    this.email,
    this.officeHours,
    this.services = const [],
    this.procedures = const [],
    this.announcements,
  });

  factory Department.fromJson(Map<String, dynamic> json) {
    return Department(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      type: json['type'],
      location: json['location'],
      phone: json['phone'],
      email: json['email'],
      officeHours: json['office_hours'],
      services: json['services'] != null
          ? List<String>.from(json['services'])
          : [],
      procedures: json['procedures'] != null
          ? List<String>.from(json['procedures'])
          : [],
      announcements: json['announcements'] != null
          ? (json['announcements'] as List)
              .map((a) => Announcement.fromJson(a))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'type': type,
      'location': location,
      'phone': phone,
      'email': email,
      'office_hours': officeHours,
      'services': services,
      'procedures': procedures,
      'announcements': announcements?.map((a) => a.toJson()).toList(),
    };
  }

  bool get isAcademic => type == 'academic';
  bool get isStudentService => type == 'student_service';
  bool get isAdministrative => type == 'administrative';

  @override
  String toString() {
    return 'Department(id: $id, name: $name, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Department && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

// Import Announcement model (will be defined in announcement.dart)
class Announcement {
  final int id;
  final String title;
  final String content;
  final int? departmentId;
  final String priority;
  final List<String> targetAudience;
  final bool isActive;
  final DateTime? publishedAt;
  final DateTime? expiresAt;
  final DateTime createdAt;
  final Department? department;

  Announcement({
    required this.id,
    required this.title,
    required this.content,
    this.departmentId,
    required this.priority,
    this.targetAudience = const [],
    required this.isActive,
    this.publishedAt,
    this.expiresAt,
    required this.createdAt,
    this.department,
  });

  factory Announcement.fromJson(Map<String, dynamic> json) {
    return Announcement(
      id: json['id'],
      title: json['title'],
      content: json['content'],
      departmentId: json['department_id'],
      priority: json['priority'],
      targetAudience: json['target_audience'] != null
          ? List<String>.from(json['target_audience'])
          : [],
      isActive: json['is_active'] ?? true,
      publishedAt: json['published_at'] != null
          ? DateTime.parse(json['published_at'])
          : null,
      expiresAt: json['expires_at'] != null
          ? DateTime.parse(json['expires_at'])
          : null,
      createdAt: DateTime.parse(json['created_at']),
      department: json['department'] != null
          ? Department.fromJson(json['department'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'department_id': departmentId,
      'priority': priority,
      'target_audience': targetAudience,
      'is_active': isActive,
      'published_at': publishedAt?.toIso8601String(),
      'expires_at': expiresAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'department': department?.toJson(),
    };
  }

  bool get isUrgent => priority == 'urgent';
  bool get isHigh => priority == 'high';
  bool get isExpired => expiresAt != null && DateTime.now().isAfter(expiresAt!);
  bool get isPublished => publishedAt != null && DateTime.now().isAfter(publishedAt!);

  @override
  String toString() {
    return 'Announcement(id: $id, title: $title, priority: $priority)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Announcement && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
