import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../routes/app_routes.dart';

class StudentServicesDetail extends StatefulWidget {
  const StudentServicesDetail({super.key});

  @override
  State<StudentServicesDetail> createState() => _StudentServicesDetailState();
}

class _StudentServicesDetailState extends State<StudentServicesDetail> {
  Map<String, dynamic>? serviceData;
  bool _isLoading = true;

  // Mock service data for Bestlink College of the Philippines departments
  final Map<String, Map<String, dynamic>> _mockServiceDataMap = {
    'registrar': {
    'id': 'registrar',
      'name': 'Registrar',
      'description': 'The Registrar Office at Bestlink College of the Philippines handles academic records, enrollment services, and official document processing for all students.',
      'category': 'Student Services',
      'location': 'Main Building, Ground Floor',
    'hours': {
      'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
      'weekend': 'Saturday: 8:00 AM - 12:00 PM',
      'holiday': 'Closed on Sundays and Holidays',
    },
    'contacts': {
        'phone': '+63 2 1234 5678',
        'email': 'registrar@bestlink.edu.ph',
        'extension': 'Ext. 101',
    },
    'staff': [
        {'name': 'Ms. Maria Santos', 'position': 'Registrar', 'email': 'msantos@bestlink.edu.ph'},
        {'name': 'Mr. John Cruz', 'position': 'Assistant Registrar', 'email': 'jcruz@bestlink.edu.ph'},
    ],
    'services': [
      {
        'name': 'Enrollment Services',
        'description': 'Course registration, add/drop, and schedule changes',
          'requirements': ['Valid Student ID', 'Payment Receipt', 'Academic Clearance'],
        'processingTime': '1-2 days',
        'fee': 'Free for regular enrollment',
      },
      {
        'name': 'Transcript of Records',
          'description': 'Official academic transcript for graduates and transferees',
        'requirements': ['Request Form', 'Valid ID', 'Payment Receipt'],
        'processingTime': '3-5 working days',
        'fee': '₱200 per copy',
      },
      {
        'name': 'Certificate of Enrollment',
        'description': 'Official certification of current enrollment status',
        'requirements': ['Request Form', 'Student ID', 'Payment Receipt'],
        'processingTime': '1-2 working days',
        'fee': '₱50 per copy',
      },
    ],
    'procedures': [
      'Visit the Registrar Office during business hours',
      'Fill out the appropriate request form',
      'Present required documents and valid ID',
      'Pay the required fees at the cashier',
      'Submit the completed form and payment receipt',
      'Collect your documents on the specified date',
    ],
    'announcements': [
      {
        'title': 'Extended Hours During Enrollment',
          'content': 'The Registrar Office will be open until 7:00 PM during enrollment period (January 15-25, 2025)',
        'date': '2025-01-10',
        'type': 'info',
      },
      ],
    },
    'information_technology': {
      'id': 'information_technology',
      'name': 'Information Technology',
      'description': 'The Information Technology Department at Bestlink College offers comprehensive IT programs including BS Information Technology and BS Computer Science, providing students with cutting-edge technical skills and knowledge.',
      'category': 'Academic Department',
      'location': 'IT Building, 2nd Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Saturday: 8:00 AM - 12:00 PM',
        'holiday': 'Closed on Holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5679',
        'email': 'it@bestlink.edu.ph',
        'extension': 'Ext. 201',
      },
      'staff': [
        {'name': 'Dr. Carlos Mendoza', 'position': 'Department Head', 'email': 'cmendoza@bestlink.edu.ph'},
        {'name': 'Ms. Ana Rodriguez', 'position': 'IT Coordinator', 'email': 'arodriguez@bestlink.edu.ph'},
        {'name': 'Mr. Luis Garcia', 'position': 'Lab Technician', 'email': 'lgarcia@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Academic Advising',
          'description': 'Course selection and academic planning for IT programs',
          'requirements': ['Student ID', 'Academic Records'],
          'processingTime': '30 minutes',
          'fee': 'Free',
        },
        {
          'name': 'Lab Access',
          'description': 'Computer laboratory access for IT students',
          'requirements': ['Student ID', 'Lab Schedule'],
          'processingTime': 'Immediate',
          'fee': 'Free',
        },
        {
          'name': 'Technical Support',
          'description': 'IT-related technical assistance and troubleshooting',
          'requirements': ['Student ID', 'Problem Description'],
          'processingTime': 'Same day',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Visit the IT Department office during business hours',
        'Present valid student ID',
        'Fill out the appropriate request form',
        'Wait for staff assistance',
        'Follow up on request status',
      ],
      'announcements': [
        {
          'title': 'IT Lab Maintenance',
          'content': 'Computer laboratories will be under maintenance this weekend. Normal operations resume Monday.',
          'date': '2025-01-12',
          'type': 'warning',
        },
      ],
    },
    'guidance_counseling': {
      'id': 'guidance_counseling',
      'name': 'Guidance and Counseling',
      'description': 'The Guidance and Counseling Office at Bestlink College provides comprehensive support services including academic counseling, career guidance, and personal development programs for all students.',
      'category': 'Student Services',
      'location': 'Student Center, 3rd Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'By appointment only',
        'holiday': 'Emergency counseling available',
      },
      'contacts': {
        'phone': '+63 2 1234 5680',
        'email': 'guidance@bestlink.edu.ph',
        'extension': 'Ext. 301',
      },
      'staff': [
        {'name': 'Dr. Patricia Lopez', 'position': 'Guidance Counselor', 'email': 'plopez@bestlink.edu.ph'},
        {'name': 'Ms. Carmen Reyes', 'position': 'Career Counselor', 'email': 'creyes@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Academic Counseling',
          'description': 'Course selection, study strategies, and academic planning',
          'requirements': ['Student ID', 'Academic Records'],
          'processingTime': '1 hour session',
          'fee': 'Free',
        },
        {
          'name': 'Career Guidance',
          'description': 'Career assessment, job search assistance, and resume building',
          'requirements': ['Student ID', 'Career Interest Form'],
          'processingTime': '1-2 hours',
          'fee': 'Free',
        },
        {
          'name': 'Personal Counseling',
          'description': 'Individual counseling for personal and emotional support',
          'requirements': ['Student ID', 'Confidentiality Agreement'],
          'processingTime': '45-60 minutes',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Schedule an appointment online or call the office',
        'Complete pre-counseling forms',
        'Attend scheduled counseling session',
        'Follow up on action plans',
        'Schedule additional sessions if needed',
      ],
      'announcements': [
        {
          'title': 'Career Fair 2025',
          'content': 'Bestlink College Career Fair will be held on March 15, 2025. Register now for early access.',
          'date': '2025-01-08',
          'type': 'info',
        },
      ],
    },
    'health_services': {
      'id': 'health_services',
      'name': 'Health Services (Clinic)',
      'description': 'The Health Services Clinic at Bestlink College provides comprehensive medical care, health education, and wellness programs to ensure student health and safety on campus.',
      'category': 'Student Services',
      'location': 'Health Center, Ground Floor',
      'hours': {
        'weekday': 'Monday - Friday: 7:00 AM - 5:00 PM',
        'weekend': 'Saturday: 8:00 AM - 12:00 PM',
        'holiday': 'Emergency services available',
      },
      'contacts': {
        'phone': '+63 2 1234 5681',
        'email': 'health@bestlink.edu.ph',
        'extension': 'Ext. 401',
      },
      'staff': [
        {'name': 'Dr. Roberto Martinez', 'position': 'Campus Physician', 'email': 'rmartinez@bestlink.edu.ph'},
        {'name': 'Ms. Elena Torres', 'position': 'School Nurse', 'email': 'etorres@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Medical Consultation',
          'description': 'General health check-ups and medical consultations',
          'requirements': ['Student ID', 'Health Form'],
          'processingTime': '30-45 minutes',
          'fee': 'Free for students',
        },
        {
          'name': 'First Aid Treatment',
          'description': 'Emergency first aid and minor injury treatment',
          'requirements': ['Student ID'],
          'processingTime': 'Immediate',
          'fee': 'Free',
        },
        {
          'name': 'Health Education',
          'description': 'Health awareness programs and wellness workshops',
          'requirements': ['Student ID', 'Registration'],
          'processingTime': '1-2 hours',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Present student ID at health center',
        'Fill out health information form',
        'Wait for medical consultation',
        'Follow medical advice and prescriptions',
        'Schedule follow-up if needed',
      ],
      'announcements': [
        {
          'title': 'Flu Vaccination Program',
          'content': 'Free flu vaccinations available for all Bestlink College students. Schedule your appointment now.',
        'date': '2025-01-05',
          'type': 'info',
        },
      ],
    },
    'scholarship_financial_assistance': {
      'id': 'scholarship_financial_assistance',
      'name': 'Scholarship and Financial Assistance',
      'description': 'The Scholarship and Financial Assistance Office at Bestlink College helps students access various scholarship programs, grants, and financial aid to support their education.',
      'category': 'Student Services',
      'location': 'Administration Building, 1st Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Closed',
        'holiday': 'Closed on holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5682',
        'email': 'scholarship@bestlink.edu.ph',
        'extension': 'Ext. 103',
      },
      'staff': [
        {'name': 'Ms. Isabel Morales', 'position': 'Financial Aid Director', 'email': 'imorales@bestlink.edu.ph'},
        {'name': 'Mr. Fernando Ramos', 'position': 'Scholarship Coordinator', 'email': 'framos@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Scholarship Application',
          'description': 'Assistance with scholarship applications and requirements',
          'requirements': ['Student ID', 'Academic Records', 'Financial Documents'],
          'processingTime': '2-3 weeks',
          'fee': 'Free',
        },
        {
          'name': 'Financial Aid Counseling',
          'description': 'Guidance on available financial assistance programs',
          'requirements': ['Student ID', 'Family Income Documents'],
          'processingTime': '1 hour',
          'fee': 'Free',
        },
        {
          'name': 'Student Loan Information',
          'description': 'Information and assistance with student loan programs',
          'requirements': ['Student ID', 'Co-signer Information'],
          'processingTime': '1-2 hours',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Schedule appointment with financial aid counselor',
        'Gather required financial documents',
        'Complete application forms',
        'Submit application and supporting documents',
        'Follow up on application status',
      ],
      'announcements': [
        {
          'title': 'New Scholarship Program',
          'content': 'Bestlink College Merit-based scholarship program now accepting applications. Deadline: February 28, 2025.',
          'date': '2025-01-03',
        'type': 'update',
      },
    ],
    },
    'hospitality_management': {
      'id': 'hospitality_management',
      'name': 'Hospitality Management',
      'description': 'The Hospitality Management Department at Bestlink College offers comprehensive programs in hotel and restaurant management, preparing students for careers in the hospitality industry.',
      'category': 'Academic Department',
      'location': 'Hospitality Building, 2nd Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Saturday: 8:00 AM - 12:00 PM',
        'holiday': 'Closed on Holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5683',
        'email': 'hospitality@bestlink.edu.ph',
        'extension': 'Ext. 202',
      },
      'staff': [
        {'name': 'Ms. Sofia Reyes', 'position': 'Department Head', 'email': 'sreyes@bestlink.edu.ph'},
        {'name': 'Mr. Miguel Santos', 'position': 'Hospitality Coordinator', 'email': 'msantos@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Academic Advising',
          'description': 'Course selection and career planning for hospitality programs',
          'requirements': ['Student ID', 'Academic Records'],
          'processingTime': '30 minutes',
          'fee': 'Free',
        },
        {
          'name': 'Kitchen Lab Access',
          'description': 'Access to culinary laboratories and equipment',
          'requirements': ['Student ID', 'Safety Certificate'],
          'processingTime': 'Immediate',
          'fee': 'Free',
        },
        {
          'name': 'Industry Training',
          'description': 'Internship and industry placement assistance',
          'requirements': ['Student ID', 'Training Agreement'],
          'processingTime': '1-2 weeks',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Visit the Hospitality Management office',
        'Present valid student ID',
        'Fill out the appropriate request form',
        'Wait for staff assistance',
        'Follow up on request status',
      ],
      'announcements': [
        {
          'title': 'Hotel Industry Partnership',
          'content': 'New partnership with major hotels for student internships. Apply now!',
          'date': '2025-01-15',
          'type': 'info',
        },
      ],
    },
    'office_administration': {
      'id': 'office_administration',
      'name': 'Office Administration',
      'description': 'The Office Administration Department at Bestlink College provides comprehensive training in business office management, preparing students for administrative careers.',
      'category': 'Academic Department',
      'location': 'Business Building, 1st Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Saturday: 8:00 AM - 12:00 PM',
        'holiday': 'Closed on Holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5684',
        'email': 'officeadmin@bestlink.edu.ph',
        'extension': 'Ext. 203',
      },
      'staff': [
        {'name': 'Ms. Elena Cruz', 'position': 'Department Head', 'email': 'ecruz@bestlink.edu.ph'},
        {'name': 'Mr. Roberto Garcia', 'position': 'Administration Coordinator', 'email': 'rgarcia@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Academic Advising',
          'description': 'Course selection and career planning for office administration',
          'requirements': ['Student ID', 'Academic Records'],
          'processingTime': '30 minutes',
          'fee': 'Free',
        },
        {
          'name': 'Computer Lab Access',
          'description': 'Access to business software and office equipment',
          'requirements': ['Student ID', 'Lab Schedule'],
          'processingTime': 'Immediate',
          'fee': 'Free',
        },
        {
          'name': 'Internship Placement',
          'description': 'Office administration internship opportunities',
          'requirements': ['Student ID', 'Resume'],
          'processingTime': '1-2 weeks',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Visit the Office Administration office',
        'Present valid student ID',
        'Fill out the appropriate request form',
        'Wait for staff assistance',
        'Follow up on request status',
      ],
      'announcements': [
        {
          'title': 'Office Skills Workshop',
          'content': 'Free office skills workshop for all students. Registration required.',
          'date': '2025-01-20',
          'type': 'info',
        },
      ],
    },
    'business_administration': {
      'id': 'business_administration',
      'name': 'Business Administration',
      'description': 'The Business Administration Department at Bestlink College offers comprehensive programs in management and entrepreneurship, preparing students for leadership roles in business.',
      'category': 'Academic Department',
      'location': 'Business Building, 2nd Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Saturday: 8:00 AM - 12:00 PM',
        'holiday': 'Closed on Holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5685',
        'email': 'business@bestlink.edu.ph',
        'extension': 'Ext. 204',
      },
      'staff': [
        {'name': 'Dr. Maria Lopez', 'position': 'Department Head', 'email': 'mlopez@bestlink.edu.ph'},
        {'name': 'Mr. Carlos Mendoza', 'position': 'Business Coordinator', 'email': 'cmendoza@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Academic Advising',
          'description': 'Course selection and career planning for business programs',
          'requirements': ['Student ID', 'Academic Records'],
          'processingTime': '30 minutes',
          'fee': 'Free',
        },
        {
          'name': 'Case Study Library',
          'description': 'Access to business case studies and research materials',
          'requirements': ['Student ID', 'Library Card'],
          'processingTime': 'Immediate',
          'fee': 'Free',
        },
        {
          'name': 'Business Plan Development',
          'description': 'Assistance with business plan creation and development',
          'requirements': ['Student ID', 'Business Idea'],
          'processingTime': '1-2 weeks',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Visit the Business Administration office',
        'Present valid student ID',
        'Fill out the appropriate request form',
        'Wait for staff assistance',
        'Follow up on request status',
      ],
      'announcements': [
        {
          'title': 'Business Plan Competition',
          'content': 'Annual business plan competition. Prizes up to ₱50,000!',
          'date': '2025-01-25',
          'type': 'update',
        },
      ],
    },
    'criminology': {
      'id': 'criminology',
      'name': 'Criminology',
      'description': 'The Criminology Department at Bestlink College offers comprehensive programs in criminal justice studies, preparing students for careers in law enforcement and security.',
      'category': 'Academic Department',
      'location': 'Criminology Building, 1st Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Saturday: 8:00 AM - 12:00 PM',
        'holiday': 'Closed on Holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5686',
        'email': 'criminology@bestlink.edu.ph',
        'extension': 'Ext. 205',
        
      },
      'staff': [
        {'name': 'Dr. Antonio Rivera', 'position': 'Department Head', 'email': 'arivera@bestlink.edu.ph'},
        {'name': 'Ms. Patricia Torres', 'position': 'Criminology Coordinator', 'email': 'ptorres@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Academic Advising',
          'description': 'Course selection and career planning for criminology programs',
          'requirements': ['Student ID', 'Academic Records'],
          'processingTime': '30 minutes',
          'fee': 'Free',
        },
        {
          'name': 'Forensic Lab Access',
          'description': 'Access to forensic science laboratories',
          'requirements': ['Student ID', 'Safety Training'],
          'processingTime': 'Immediate',
          'fee': 'Free',
        },
        {
          'name': 'Field Training',
          'description': 'Practical training with law enforcement agencies',
          'requirements': ['Student ID', 'Clearance Certificate'],
          'processingTime': '2-3 weeks',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Visit the Criminology office',
        'Present valid student ID',
        'Fill out the appropriate request form',
        'Wait for staff assistance',
        'Follow up on request status',
      ],
      'announcements': [
        {
          'title': 'Police Partnership Program',
          'content': 'New partnership with local police for student training programs.',
          'date': '2025-01-18',
          'type': 'info',
        },
      ],
    },
    'elementary_education': {
      'id': 'elementary_education',
      'name': 'Elementary Education',
      'description': 'The Elementary Education Department at Bestlink College prepares future educators for primary education, focusing on child development and teaching methodologies.',
      'category': 'Academic Department',
      'location': 'Education Building, 1st Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Saturday: 8:00 AM - 12:00 PM',
        'holiday': 'Closed on Holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5687',
        'email': 'elementary@bestlink.edu.ph',
        'extension': 'Ext. 206',
      },
      'staff': [
        {'name': 'Dr. Carmen Flores', 'position': 'Department Head', 'email': 'cflores@bestlink.edu.ph'},
        {'name': 'Ms. Rosa Martinez', 'position': 'Education Coordinator', 'email': 'rmartinez@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Academic Advising',
          'description': 'Course selection and career planning for elementary education',
          'requirements': ['Student ID', 'Academic Records'],
          'processingTime': '30 minutes',
          'fee': 'Free',
        },
        {
          'name': 'Teaching Lab Access',
          'description': 'Access to teaching laboratories and materials',
          'requirements': ['Student ID', 'Lab Schedule'],
          'processingTime': 'Immediate',
          'fee': 'Free',
        },
        {
          'name': 'Student Teaching',
          'description': 'Field experience in elementary schools',
          'requirements': ['Student ID', 'Teaching Permit'],
          'processingTime': '1-2 weeks',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Visit the Elementary Education office',
        'Present valid student ID',
        'Fill out the appropriate request form',
        'Wait for staff assistance',
        'Follow up on request status',
      ],
      'announcements': [
        {
          'title': 'Teaching Demo Workshop',
          'content': 'Free teaching demonstration workshop for education students.',
          'date': '2025-01-22',
          'type': 'info',
        },
      ],
    },
    'secondary_education': {
      'id': 'secondary_education',
      'name': 'Secondary Education',
      'description': 'The Secondary Education Department at Bestlink College prepares future educators for high school teaching, focusing on subject specialization and adolescent development.',
      'category': 'Academic Department',
      'location': 'Education Building, 2nd Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Saturday: 8:00 AM - 12:00 PM',
        'holiday': 'Closed on Holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5688',
        'email': 'secondary@bestlink.edu.ph',
        'extension': 'Ext. 207',
      },
      'staff': [
        {'name': 'Dr. Jose Santos', 'position': 'Department Head', 'email': 'jsantos@bestlink.edu.ph'},
        {'name': 'Ms. Ana Rodriguez', 'position': 'Education Coordinator', 'email': 'arodriguez@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Academic Advising',
          'description': 'Course selection and career planning for secondary education',
          'requirements': ['Student ID', 'Academic Records'],
          'processingTime': '30 minutes',
          'fee': 'Free',
        },
        {
          'name': 'Subject Specialization',
          'description': 'Guidance on subject area specialization',
          'requirements': ['Student ID', 'Interest Assessment'],
          'processingTime': '1 hour',
          'fee': 'Free',
        },
        {
          'name': 'Student Teaching',
          'description': 'Field experience in secondary schools',
          'requirements': ['Student ID', 'Teaching Permit'],
          'processingTime': '1-2 weeks',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Visit the Secondary Education office',
        'Present valid student ID',
        'Fill out the appropriate request form',
        'Wait for staff assistance',
        'Follow up on request status',
      ],
      'announcements': [
        {
          'title': 'Subject Area Workshop',
          'content': 'Workshop on choosing subject specializations for teaching.',
          'date': '2025-01-28',
          'type': 'info',
        },
      ],
    },
    'computer_engineering': {
      'id': 'computer_engineering',
      'name': 'Computer Engineering',
      'description': 'The Computer Engineering Department at Bestlink College offers comprehensive programs in hardware and software engineering, preparing students for careers in technology development.',
      'category': 'Academic Department',
      'location': 'Engineering Building, 2nd Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Saturday: 8:00 AM - 12:00 PM',
        'holiday': 'Closed on Holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5689',
        'email': 'computereng@bestlink.edu.ph',
        'extension': 'Ext. 208',
      },
      'staff': [
        {'name': 'Dr. Luis Garcia', 'position': 'Department Head', 'email': 'lgarcia@bestlink.edu.ph'},
        {'name': 'Mr. Miguel Torres', 'position': 'Engineering Coordinator', 'email': 'mtorres@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Academic Advising',
          'description': 'Course selection and career planning for computer engineering',
          'requirements': ['Student ID', 'Academic Records'],
          'processingTime': '30 minutes',
          'fee': 'Free',
        },
        {
          'name': 'Hardware Lab Access',
          'description': 'Access to computer hardware laboratories',
          'requirements': ['Student ID', 'Safety Training'],
          'processingTime': 'Immediate',
          'fee': 'Free',
        },
        {
          'name': 'Project Development',
          'description': 'Assistance with engineering projects and research',
          'requirements': ['Student ID', 'Project Proposal'],
          'processingTime': '1-2 weeks',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Visit the Computer Engineering office',
        'Present valid student ID',
        'Fill out the appropriate request form',
        'Wait for staff assistance',
        'Follow up on request status',
      ],
      'announcements': [
        {
          'title': 'Engineering Project Fair',
          'content': 'Annual engineering project fair. Showcase your innovations!',
          'date': '2025-02-01',
          'type': 'update',
        },
      ],
    },
    'tourism_management': {
      'id': 'tourism_management',
      'name': 'Tourism Management',
      'description': 'The Tourism Management Department at Bestlink College offers comprehensive programs in travel and tourism studies, preparing students for careers in the tourism industry.',
      'category': 'Academic Department',
      'location': 'Tourism Building, 1st Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Saturday: 8:00 AM - 12:00 PM',
        'holiday': 'Closed on Holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5690',
        'email': 'tourism@bestlink.edu.ph',
        'extension': 'Ext. 209',
      },
      'staff': [
        {'name': 'Ms. Isabel Morales', 'position': 'Department Head', 'email': 'imorales@bestlink.edu.ph'},
        {'name': 'Mr. Fernando Ramos', 'position': 'Tourism Coordinator', 'email': 'framos@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Academic Advising',
          'description': 'Course selection and career planning for tourism programs',
          'requirements': ['Student ID', 'Academic Records'],
          'processingTime': '30 minutes',
          'fee': 'Free',
        },
        {
          'name': 'Travel Lab Access',
          'description': 'Access to travel planning and booking systems',
          'requirements': ['Student ID', 'Lab Schedule'],
          'processingTime': 'Immediate',
          'fee': 'Free',
        },
        {
          'name': 'Industry Internship',
          'description': 'Internship opportunities with tourism companies',
          'requirements': ['Student ID', 'Resume'],
          'processingTime': '1-2 weeks',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Visit the Tourism Management office',
        'Present valid student ID',
        'Fill out the appropriate request form',
        'Wait for staff assistance',
        'Follow up on request status',
      ],
      'announcements': [
        {
          'title': 'Tourism Industry Partnership',
          'content': 'New partnerships with major travel agencies for student internships.',
          'date': '2025-01-30',
          'type': 'info',
        },
      ],
    },
    'entrepreneurship': {
      'id': 'entrepreneurship',
      'name': 'Entrepreneurship',
      'description': 'The Entrepreneurship Department at Bestlink College offers comprehensive programs in business innovation, preparing students to start and manage their own businesses.',
      'category': 'Academic Department',
      'location': 'Business Building, 3rd Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Saturday: 8:00 AM - 12:00 PM',
        'holiday': 'Closed on Holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5691',
        'email': 'entrepreneurship@bestlink.edu.ph',
        'extension': 'Ext. 210',
      },
      'staff': [
        {'name': 'Dr. Roberto Martinez', 'position': 'Department Head', 'email': 'rmartinez@bestlink.edu.ph'},
        {'name': 'Ms. Elena Torres', 'position': 'Entrepreneurship Coordinator', 'email': 'etorres@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Academic Advising',
          'description': 'Course selection and career planning for entrepreneurship',
          'requirements': ['Student ID', 'Academic Records'],
          'processingTime': '30 minutes',
          'fee': 'Free',
        },
        {
          'name': 'Business Incubator',
          'description': 'Access to business development resources and mentorship',
          'requirements': ['Student ID', 'Business Plan'],
          'processingTime': '1 week',
          'fee': 'Free',
        },
        {
          'name': 'Startup Funding',
          'description': 'Assistance with startup funding and investment',
          'requirements': ['Student ID', 'Financial Projections'],
          'processingTime': '2-3 weeks',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Visit the Entrepreneurship office',
        'Present valid student ID',
        'Fill out the appropriate request form',
        'Wait for staff assistance',
        'Follow up on request status',
      ],
      'announcements': [
        {
          'title': 'Startup Pitch Competition',
          'content': 'Annual startup pitch competition. Win up to ₱100,000 in funding!',
          'date': '2025-02-05',
          'type': 'update',
        },
      ],
    },
    'accounting_information_system': {
      'id': 'accounting_information_system',
      'name': 'Accounting Information System',
      'description': 'The Accounting Information System Department at Bestlink College offers comprehensive programs in financial management and systems, preparing students for careers in accounting and finance.',
      'category': 'Academic Department',
      'location': 'Business Building, 4th Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Saturday: 8:00 AM - 12:00 PM',
        'holiday': 'Closed on Holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5692',
        'email': 'accounting@bestlink.edu.ph',
        'extension': 'Ext. 211',
      },
      'staff': [
        {'name': 'Dr. Patricia Lopez', 'position': 'Department Head', 'email': 'plopez@bestlink.edu.ph'},
        {'name': 'Mr. Carlos Mendoza', 'position': 'Accounting Coordinator', 'email': 'cmendoza@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Academic Advising',
          'description': 'Course selection and career planning for accounting programs',
          'requirements': ['Student ID', 'Academic Records'],
          'processingTime': '30 minutes',
          'fee': 'Free',
        },
        {
          'name': 'Accounting Lab Access',
          'description': 'Access to accounting software and systems',
          'requirements': ['Student ID', 'Lab Schedule'],
          'processingTime': 'Immediate',
          'fee': 'Free',
        },
        {
          'name': 'CPA Review Program',
          'description': 'Assistance with CPA licensure preparation',
          'requirements': ['Student ID', 'Graduation Certificate'],
          'processingTime': '1 week',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Visit the Accounting Information System office',
        'Present valid student ID',
        'Fill out the appropriate request form',
        'Wait for staff assistance',
        'Follow up on request status',
      ],
      'announcements': [
        {
          'title': 'CPA Review Scholarship',
          'content': 'Free CPA review program for top accounting students.',
          'date': '2025-02-10',
          'type': 'info',
        },
      ],
    },
    'psychology': {
      'id': 'psychology',
      'name': 'Psychology',
      'description': 'The Psychology Department at Bestlink College offers comprehensive programs in behavioral science, preparing students for careers in counseling, research, and human services.',
      'category': 'Academic Department',
      'location': 'Psychology Building, 1st Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Saturday: 8:00 AM - 12:00 PM',
        'holiday': 'Closed on Holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5693',
        'email': 'psychology@bestlink.edu.ph',
        'extension': 'Ext. 212',
      },
      'staff': [
        {'name': 'Dr. Carmen Reyes', 'position': 'Department Head', 'email': 'creyes@bestlink.edu.ph'},
        {'name': 'Ms. Sofia Santos', 'position': 'Psychology Coordinator', 'email': 'ssantos@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Academic Advising',
          'description': 'Course selection and career planning for psychology programs',
          'requirements': ['Student ID', 'Academic Records'],
          'processingTime': '30 minutes',
          'fee': 'Free',
        },
        {
          'name': 'Psychology Lab Access',
          'description': 'Access to psychological testing and research facilities',
          'requirements': ['Student ID', 'Ethics Training'],
          'processingTime': 'Immediate',
          'fee': 'Free',
        },
        {
          'name': 'Clinical Training',
          'description': 'Supervised clinical experience and training',
          'requirements': ['Student ID', 'Clinical Agreement'],
          'processingTime': '1-2 weeks',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Visit the Psychology office',
        'Present valid student ID',
        'Fill out the appropriate request form',
        'Wait for staff assistance',
        'Follow up on request status',
      ],
      'announcements': [
        {
          'title': 'Psychology Research Conference',
          'content': 'Annual psychology research conference. Submit your papers now!',
          'date': '2025-02-15',
          'type': 'info',
        },
      ],
    },
    'campus_ministry': {
      'id': 'campus_ministry',
      'name': 'Campus Ministry',
      'description': 'The Campus Ministry at Bestlink College provides spiritual guidance, community service opportunities, and religious activities for students of all faiths.',
      'category': 'Student Services',
      'location': 'Chapel Building, Ground Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Saturday: 8:00 AM - 12:00 PM',
        'holiday': 'Special services during holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5694',
        'email': 'ministry@bestlink.edu.ph',
        'extension': 'Ext. 301',
      },
      'staff': [
        {'name': 'Fr. Michael Santos', 'position': 'Campus Chaplain', 'email': 'msantos@bestlink.edu.ph'},
        {'name': 'Ms. Grace Morales', 'position': 'Ministry Coordinator', 'email': 'gmorales@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Spiritual Counseling',
          'description': 'One-on-one spiritual guidance and counseling',
          'requirements': ['Student ID', 'Appointment'],
          'processingTime': '30-60 minutes',
          'fee': 'Free',
        },
        {
          'name': 'Community Service',
          'description': 'Volunteer opportunities and community outreach programs',
          'requirements': ['Student ID', 'Volunteer Form'],
          'processingTime': 'Immediate',
          'fee': 'Free',
        },
        {
          'name': 'Religious Activities',
          'description': 'Participation in religious events and ceremonies',
          'requirements': ['Student ID', 'Registration'],
          'processingTime': 'Same day',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Visit the Campus Ministry office',
        'Present valid student ID',
        'Fill out the appropriate request form',
        'Wait for staff assistance',
        'Follow up on request status',
      ],
      'announcements': [
        {
          'title': 'Community Service Day',
          'content': 'Monthly community service day. Join us in helping the community!',
          'date': '2025-01-20',
          'type': 'info',
        },
      ],
    },
    'student_affairs': {
      'id': 'student_affairs',
      'name': 'Student Affairs',
      'description': 'The Student Affairs Office at Bestlink College manages student organizations, activities, and provides support for student life and development.',
      'category': 'Student Services',
      'location': 'Student Center, 2nd Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Saturday: 8:00 AM - 12:00 PM',
        'holiday': 'Closed on Holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5695',
        'email': 'studentaffairs@bestlink.edu.ph',
        'extension': 'Ext. 302',
      },
      'staff': [
        {'name': 'Ms. Lisa Cruz', 'position': 'Student Affairs Director', 'email': 'lcruz@bestlink.edu.ph'},
        {'name': 'Mr. David Torres', 'position': 'Activities Coordinator', 'email': 'dtorres@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Organization Registration',
          'description': 'Register new student organizations and clubs',
          'requirements': ['Student ID', 'Organization Constitution'],
          'processingTime': '1-2 weeks',
          'fee': 'Free',
        },
        {
          'name': 'Event Planning',
          'description': 'Assistance with student event planning and coordination',
          'requirements': ['Student ID', 'Event Proposal'],
          'processingTime': '1 week',
          'fee': 'Free',
        },
        {
          'name': 'Leadership Training',
          'description': 'Leadership development programs and workshops',
          'requirements': ['Student ID', 'Registration'],
          'processingTime': '1-2 hours',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Visit the Student Affairs office',
        'Present valid student ID',
        'Fill out the appropriate request form',
        'Wait for staff assistance',
        'Follow up on request status',
      ],
      'announcements': [
        {
          'title': 'Student Leadership Summit',
          'content': 'Annual student leadership summit. Develop your leadership skills!',
          'date': '2025-02-20',
          'type': 'update',
        },
      ],
    },
    'career_placement': {
      'id': 'career_placement',
      'name': 'Career and Placement',
      'description': 'The Career and Placement Office at Bestlink College provides job opportunities, career guidance, and placement services for students and graduates.',
      'category': 'Student Services',
      'location': 'Career Center, 1st Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Closed',
        'holiday': 'Closed on Holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5696',
        'email': 'career@bestlink.edu.ph',
        'extension': 'Ext. 303',
      },
      'staff': [
        {'name': 'Ms. Jennifer Reyes', 'position': 'Career Director', 'email': 'jreyes@bestlink.edu.ph'},
        {'name': 'Mr. Mark Santos', 'position': 'Placement Coordinator', 'email': 'msantos@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Job Placement',
          'description': 'Job opportunities and placement assistance',
          'requirements': ['Student ID', 'Resume', 'Transcript'],
          'processingTime': '1-2 weeks',
          'fee': 'Free',
        },
        {
          'name': 'Career Counseling',
          'description': 'Career guidance and job search assistance',
          'requirements': ['Student ID', 'Career Interest Form'],
          'processingTime': '1 hour',
          'fee': 'Free',
        },
        {
          'name': 'Resume Building',
          'description': 'Resume writing and interview preparation',
          'requirements': ['Student ID', 'Academic Records'],
          'processingTime': '1-2 hours',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Visit the Career and Placement office',
        'Present valid student ID',
        'Fill out the appropriate request form',
        'Wait for staff assistance',
        'Follow up on request status',
      ],
      'announcements': [
        {
          'title': 'Job Fair 2025',
          'content': 'Annual job fair with top companies. Register now for early access!',
          'date': '2025-03-01',
          'type': 'info',
        },
      ],
    },
    'cashier': {
      'id': 'cashier',
      'name': 'Cashier',
      'description': 'The Cashier Office at Bestlink College handles all financial transactions including tuition payments, fees, and other financial services.',
      'category': 'Student Services',
      'location': 'Administration Building, Ground Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Saturday: 8:00 AM - 12:00 PM',
        'holiday': 'Closed on Holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5697',
        'email': 'cashier@bestlink.edu.ph',
        'extension': 'Ext. 104',
      },
      'staff': [
        {'name': 'Ms. Maria Garcia', 'position': 'Cashier Supervisor', 'email': 'mgarcia@bestlink.edu.ph'},
        {'name': 'Mr. Jose Martinez', 'position': 'Cashier', 'email': 'jmartinez@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Tuition Payment',
          'description': 'Process tuition and fee payments',
          'requirements': ['Student ID', 'Payment Slip'],
          'processingTime': '15-30 minutes',
          'fee': 'As per fee structure',
        },
        {
          'name': 'Payment Plans',
          'description': 'Set up installment payment plans',
          'requirements': ['Student ID', 'Financial Documents'],
          'processingTime': '1 hour',
          'fee': 'Free',
        },
        {
          'name': 'Receipt Issuance',
          'description': 'Issue official receipts and payment confirmations',
          'requirements': ['Student ID', 'Payment Proof'],
          'processingTime': 'Immediate',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Visit the Cashier office',
        'Present valid student ID',
        'Fill out the appropriate payment form',
        'Wait for processing',
        'Collect receipt and confirmation',
      ],
      'announcements': [
        {
          'title': 'Extended Payment Hours',
          'content': 'Cashier office extends hours during enrollment period.',
          'date': '2025-01-15',
          'type': 'info',
        },
      ],
    },
    'bookstore_uniform': {
      'id': 'bookstore_uniform',
      'name': 'Bookstore and Uniform',
      'description': 'The Bookstore and Uniform Office at Bestlink College provides academic supplies, textbooks, and official school uniforms for students.',
      'category': 'Student Services',
      'location': 'Bookstore Building, Ground Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Saturday: 8:00 AM - 12:00 PM',
        'holiday': 'Closed on Holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5698',
        'email': 'bookstore@bestlink.edu.ph',
        'extension': 'Ext. 105',
      },
      'staff': [
        {'name': 'Ms. Ana Flores', 'position': 'Bookstore Manager', 'email': 'aflores@bestlink.edu.ph'},
        {'name': 'Mr. Pedro Cruz', 'position': 'Uniform Coordinator', 'email': 'pcruz@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Textbook Purchase',
          'description': 'Purchase required textbooks and academic materials',
          'requirements': ['Student ID', 'Book List'],
          'processingTime': '15-30 minutes',
          'fee': 'As per book prices',
        },
        {
          'name': 'Uniform Fitting',
          'description': 'School uniform fitting and purchase',
          'requirements': ['Student ID', 'Size Requirements'],
          'processingTime': '30-45 minutes',
          'fee': 'As per uniform prices',
        },
        {
          'name': 'Supply Ordering',
          'description': 'Order academic supplies and materials',
          'requirements': ['Student ID', 'Supply List'],
          'processingTime': '1-2 days',
          'fee': 'As per supply prices',
        },
      ],
      'procedures': [
        'Visit the Bookstore and Uniform office',
        'Present valid student ID',
        'Select required items',
        'Proceed to payment',
        'Collect purchased items',
      ],
      'announcements': [
        {
          'title': 'New Uniform Design',
          'content': 'New school uniform design available. Get yours now!',
          'date': '2025-01-25',
          'type': 'update',
        },
      ],
    },
    'prefect_discipline': {
      'id': 'prefect_discipline',
      'name': 'Prefect of Discipline',
      'description': 'The Prefect of Discipline Office at Bestlink College handles student conduct, discipline, and ensures adherence to school policies and regulations.',
      'category': 'Student Services',
      'location': 'Discipline Office, 1st Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Closed',
        'holiday': 'Closed on Holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5699',
        'email': 'discipline@bestlink.edu.ph',
        'extension': 'Ext. 106',
      },
      'staff': [
        {'name': 'Mr. Roberto Silva', 'position': 'Prefect of Discipline', 'email': 'rsilva@bestlink.edu.ph'},
        {'name': 'Ms. Carmen Lopez', 'position': 'Discipline Coordinator', 'email': 'clopez@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Conduct Consultation',
          'description': 'Consultation on student conduct and behavior',
          'requirements': ['Student ID', 'Appointment'],
          'processingTime': '30-60 minutes',
          'fee': 'Free',
        },
        {
          'name': 'Disciplinary Hearing',
          'description': 'Formal disciplinary proceedings and hearings',
          'requirements': ['Student ID', 'Notice of Hearing'],
          'processingTime': '1-2 hours',
          'fee': 'Free',
        },
        {
          'name': 'Appeal Process',
          'description': 'Appeal disciplinary decisions and sanctions',
          'requirements': ['Student ID', 'Appeal Letter'],
          'processingTime': '1-2 weeks',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Visit the Prefect of Discipline office',
        'Present valid student ID',
        'Fill out the appropriate form',
        'Wait for staff assistance',
        'Follow up on case status',
      ],
      'announcements': [
        {
          'title': 'Student Code of Conduct Update',
          'content': 'Updated student code of conduct now available. Please review.',
          'date': '2025-01-10',
          'type': 'info',
        },
      ],
    },
    'faculty_concerns': {
      'id': 'faculty_concerns',
      'name': 'Faculty Concerns',
      'description': 'The Faculty Concerns Office at Bestlink College handles academic staff support, faculty development, and addresses faculty-related issues and concerns.',
      'category': 'Student Services',
      'location': 'Faculty Building, 2nd Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Closed',
        'holiday': 'Closed on Holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5700',
        'email': 'faculty@bestlink.edu.ph',
        'extension': 'Ext. 107',
      },
      'staff': [
        {'name': 'Dr. Elena Rodriguez', 'position': 'Faculty Affairs Director', 'email': 'erodriguez@bestlink.edu.ph'},
        {'name': 'Ms. Sofia Martinez', 'position': 'Faculty Coordinator', 'email': 'smartinez@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'Faculty Support',
          'description': 'Support services for academic staff and faculty',
          'requirements': ['Faculty ID', 'Support Request'],
          'processingTime': '1-2 days',
          'fee': 'Free',
        },
        {
          'name': 'Professional Development',
          'description': 'Faculty development programs and training',
          'requirements': ['Faculty ID', 'Development Plan'],
          'processingTime': '1 week',
          'fee': 'Free',
        },
        {
          'name': 'Academic Resources',
          'description': 'Access to academic resources and materials',
          'requirements': ['Faculty ID', 'Resource Request'],
          'processingTime': '1-2 days',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Visit the Faculty Concerns office',
        'Present valid faculty ID',
        'Fill out the appropriate request form',
        'Wait for staff assistance',
        'Follow up on request status',
      ],
      'announcements': [
        {
          'title': 'Faculty Development Workshop',
          'content': 'Monthly faculty development workshop. All faculty members welcome.',
          'date': '2025-01-30',
          'type': 'info',
        },
      ],
    },
    'mis': {
      'id': 'mis',
      'name': 'MIS (Management Information Systems)',
      'description': 'The MIS Office at Bestlink College provides information systems support, data management, and technology services for the institution.',
      'category': 'Student Services',
      'location': 'MIS Building, 1st Floor',
      'hours': {
        'weekday': 'Monday - Friday: 8:00 AM - 5:00 PM',
        'weekend': 'Closed',
        'holiday': 'Closed on Holidays',
      },
      'contacts': {
        'phone': '+63 2 1234 5701',
        'email': 'mis@bestlink.edu.ph',
        'extension': 'Ext. 108',
      },
      'staff': [
        {'name': 'Mr. Carlos Mendoza', 'position': 'MIS Director', 'email': 'cmendoza@bestlink.edu.ph'},
        {'name': 'Ms. Patricia Torres', 'position': 'Systems Administrator', 'email': 'ptorres@bestlink.edu.ph'},
      ],
      'services': [
        {
          'name': 'System Support',
          'description': 'Technical support for institutional systems',
          'requirements': ['Student ID', 'System Issue Description'],
          'processingTime': 'Same day',
          'fee': 'Free',
        },
        {
          'name': 'Data Access',
          'description': 'Access to institutional data and reports',
          'requirements': ['Student ID', 'Data Request Form'],
          'processingTime': '1-2 days',
          'fee': 'Free',
        },
        {
          'name': 'System Training',
          'description': 'Training on institutional systems and software',
          'requirements': ['Student ID', 'Training Registration'],
          'processingTime': '1-2 hours',
          'fee': 'Free',
        },
      ],
      'procedures': [
        'Visit the MIS office',
        'Present valid student ID',
        'Fill out the appropriate request form',
        'Wait for staff assistance',
        'Follow up on request status',
      ],
      'announcements': [
        {
          'title': 'System Maintenance',
          'content': 'Scheduled system maintenance this weekend. Expect brief interruptions.',
          'date': '2025-01-28',
          'type': 'warning',
        },
      ],
    },
  };

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadServiceDetails();
    });
  }

  void _loadServiceDetails() {
    setState(() => _isLoading = true);

    // Get service ID from arguments if passed from concern detail
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    String? serviceId = args?['serviceId'];
    String? serviceName = args?['serviceName'];

    // Simulate API call
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        // Get the appropriate service data based on serviceId
        String dataKey = serviceId ?? 'registrar'; // Default to registrar
        
        // Map department/service names to service IDs
        if (serviceName != null) {
          dataKey = _mapDepartmentNameToServiceId(serviceName);
        }
        
        // Get service data from the map
        serviceData = _mockServiceDataMap[dataKey] ?? _mockServiceDataMap['registrar']!;
        
        // Override name if provided
        if (serviceName != null) {
          serviceData!['name'] = serviceName;
        }
        
        _isLoading = false;
      });
    });
  }

  String _mapDepartmentNameToServiceId(String departmentName) {
    // Map Bestlink College department names to service IDs
    switch (departmentName.toLowerCase()) {
      // Academic Departments
      case 'information technology':
        return 'information_technology';
      case 'hospitality management':
        return 'hospitality_management';
      case 'office administration':
        return 'office_administration';
      case 'business administration':
        return 'business_administration';
      case 'criminology':
        return 'criminology';
      case 'elementary education':
        return 'elementary_education';
      case 'secondary education':
        return 'secondary_education';
      case 'computer engineering':
        return 'computer_engineering';
      case 'tourism management':
        return 'tourism_management';
      case 'entrepreneurship':
        return 'entrepreneurship';
      case 'accounting information system':
        return 'accounting_information_system';
      case 'psychology':
        return 'psychology';
      
      // Student Services (exact matches from home dashboard)
      case 'guidance and counseling':
        return 'guidance_counseling';
      case 'campus ministry':
        return 'campus_ministry';
      case 'student affairs':
        return 'student_affairs';
      case 'health services (clinic)':
      case 'health services':
        return 'health_services';
      case 'scholarship and financial assistance':
        return 'scholarship_financial_assistance';
      case 'career and placement':
        return 'career_placement';
      case 'registrar':
        return 'registrar';
      case 'cashier':
        return 'cashier';
      case 'bookstore and uniform':
        return 'bookstore_uniform';
      case 'prefect of discipline':
        return 'prefect_discipline';
      case 'faculty concerns':
        return 'faculty_concerns';
      case 'mis':
      case 'management information systems':
        return 'mis';
      
      default:
        return 'registrar'; // Default fallback
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: CustomAppBar(
        title: serviceData?['name'] ?? 'Service Details',
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: colorScheme.onPrimary,
            size: 24,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              _showContactOptions(context);
            },
            icon: CustomIconWidget(
              iconName: 'contact_support',
              color: colorScheme.onPrimary,
              size: 24,
            ),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : serviceData == null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomIconWidget(
                        iconName: 'error_outline',
                        color: colorScheme.error,
                        size: 48,
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        'Service not found',
                        style: theme.textTheme.headlineSmall,
                      ),
                    ],
                  ),
                )
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildServiceHeader(context),
                      _buildQuickActions(context),
                      _buildServicesList(context),
                      _buildProcedures(context),
                      _buildStaffInformation(context),
                      _buildAnnouncements(context),
                      SizedBox(height: 4.h),
                    ],
                  ),
                ),
    );
  }

  Widget _buildServiceHeader(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: EdgeInsets.all(4.w),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                serviceData!['name'],
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colorScheme.primary,
                ),
              ),
              SizedBox(height: 1.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  serviceData!['category'],
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                serviceData!['description'],
                style: theme.textTheme.bodyMedium,
              ),
              SizedBox(height: 2.h),
              _buildInfoRow(
                context,
                'Location',
                serviceData!['location'],
                'location_on',
              ),
              _buildInfoRow(
                context,
                'Phone',
                '${serviceData!['contacts']['phone']} ${serviceData!['contacts']['extension']}',
                'call',
              ),
              _buildInfoRow(
                context,
                'Email',
                serviceData!['contacts']['email'],
                'email',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Quick Actions',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 2.h),
              Row(
                children: [
                  Expanded(
                    child: _buildActionButton(
                      context,
                      'Call Office',
                      'call',
                      () => _callOffice(),
                    ),
                  ),
                  SizedBox(width: 2.w),
                  Expanded(
                    child: _buildActionButton(
                      context,
                      'Send Email',
                      'email',
                      () => _sendEmail(),
                    ),
                  ),
                  SizedBox(width: 2.w),
                  Expanded(
                    child: _buildActionButton(
                      context,
                      'Get Directions',
                      'directions',
                      () => _getDirections(),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 2.h),
              // Concern-related actions
              Container(
                padding: EdgeInsets.all(3.w),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: colorScheme.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'support_agent',
                          color: colorScheme.primary,
                          size: 20,
                        ),
                        SizedBox(width: 2.w),
                        Text(
                          'Need Help?',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      'Submit a concern or request assistance from this department.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Row(
                      children: [
                        Expanded(
                          child: _buildConcernActionButton(
                            context,
                            'Submit Concern',
                            'report_problem',
                            () => _submitConcern(),
                          ),
                        ),
                        SizedBox(width: 2.w),
                        Expanded(
                          child: _buildConcernActionButton(
                            context,
                            'View History',
                            'history',
                            () => _viewConcernHistory(),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    String label,
    String iconName,
    VoidCallback onTap,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.all(3.w),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: colorScheme.outline.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            CustomIconWidget(
              iconName: iconName,
              color: colorScheme.primary,
              size: 24,
            ),
            SizedBox(height: 1.h),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConcernActionButton(
    BuildContext context,
    String label,
    String iconName,
    VoidCallback onTap,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.all(2.w),
        decoration: BoxDecoration(
          color: colorScheme.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: colorScheme.primary.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            CustomIconWidget(
              iconName: iconName,
              color: colorScheme.primary,
              size: 20,
            ),
            SizedBox(height: 0.5.h),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: colorScheme.primary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServicesList(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.all(4.w),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Available Services',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 2.h),
              ...((serviceData!['services'] as List)
                  .map((service) => _buildServiceItem(context, service))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildServiceItem(BuildContext context, Map<String, dynamic> service) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colorScheme.outline.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  service['name'],
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                decoration: BoxDecoration(
                  color: AppTheme.successGreen.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  service['fee'],
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.successGreen,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 1.h),
          Text(
            service['description'],
            style: theme.textTheme.bodyMedium,
          ),
          SizedBox(height: 1.h),
          Row(
            children: [
              CustomIconWidget(
                iconName: 'schedule',
                color: colorScheme.onSurfaceVariant,
                size: 16,
              ),
              SizedBox(width: 1.w),
              Text(
                'Processing: ${service['processingTime']}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          if (service['requirements'] != null) ...[
            SizedBox(height: 1.h),
            Text(
              'Requirements:',
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            ...((service['requirements'] as List).map((req) => Padding(
                  padding: EdgeInsets.only(left: 4.w, top: 0.5.h),
                  child: Row(
                    children: [
                      Text('• ', style: theme.textTheme.bodySmall),
                      Expanded(
                        child: Text(
                          req,
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ))),
          ],
        ],
      ),
    );
  }

  Widget _buildProcedures(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.all(4.w),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'How to Avail Services',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 2.h),
              ...((serviceData!['procedures'] as List).asMap().entries.map(
                    (entry) => _buildProcedureStep(
                      context,
                      entry.key + 1,
                      entry.value,
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProcedureStep(BuildContext context, int step, String procedure) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: EdgeInsets.only(bottom: 1.5.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 6.w,
            height: 6.w,
            decoration: BoxDecoration(
              color: colorScheme.primary,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                step.toString(),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Text(
              procedure,
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStaffInformation(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.all(4.w),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Office Staff',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 2.h),
              ...((serviceData!['staff'] as List)
                  .map((staff) => _buildStaffCard(context, staff))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStaffCard(BuildContext context, Map<String, dynamic> staff) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: EdgeInsets.only(bottom: 1.h),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colorScheme.outline.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: colorScheme.primaryContainer,
            child: CustomIconWidget(
              iconName: 'person',
              color: colorScheme.primary,
              size: 24,
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  staff['name'],
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  staff['position'],
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
                Text(
                  staff['email'],
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              // Send email to staff
            },
            icon: CustomIconWidget(
              iconName: 'email',
              color: colorScheme.primary,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnnouncements(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.all(4.w),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Recent Announcements',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 2.h),
              ...((serviceData!['announcements'] as List).map((announcement) =>
                  _buildAnnouncementCard(context, announcement))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnnouncementCard(
    BuildContext context,
    Map<String, dynamic> announcement,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    Color getAnnouncementColor(String type) {
      switch (type) {
        case 'info':
          return AppTheme.interactiveBlue;
        case 'warning':
          return AppTheme.warningAmber;
        case 'update':
          return AppTheme.successGreen;
        default:
          return colorScheme.primary;
      }
    }

    final announcementColor = getAnnouncementColor(announcement['type']);

    return Container(
      margin: EdgeInsets.only(bottom: 1.h),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: announcementColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: announcementColor.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  announcement['title'],
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: announcementColor,
                  ),
                ),
              ),
              Text(
                announcement['date'],
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          SizedBox(height: 0.5.h),
          Text(
            announcement['content'],
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    String label,
    String value,
    String iconName,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: EdgeInsets.only(bottom: 1.h),
      child: Row(
        children: [
          CustomIconWidget(
            iconName: iconName,
            color: colorScheme.primary,
            size: 20,
          ),
          SizedBox(width: 2.w),
          Text(
            '$label: ',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  void _showContactOptions(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Contact Options',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 2.h),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'call',
                color: colorScheme.primary,
                size: 24,
              ),
              title: Text('Call Office'),
              subtitle: Text(serviceData!['contacts']['phone']),
              onTap: () {
                Navigator.pop(context);
                _callOffice();
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'email',
                color: colorScheme.primary,
                size: 24,
              ),
              title: Text('Send Email'),
              subtitle: Text(serviceData!['contacts']['email']),
              onTap: () {
                Navigator.pop(context);
                _sendEmail();
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'location_on',
                color: colorScheme.primary,
                size: 24,
              ),
              title: Text('Get Directions'),
              subtitle: Text(serviceData!['location']),
              onTap: () {
                Navigator.pop(context);
                _getDirections();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _callOffice() {
    // Implement call functionality
  }

  void _sendEmail() {
    // Implement email functionality
  }

  void _getDirections() {
    // Implement directions functionality
  }

  void _submitConcern() {
    // Navigate to submit concern screen with pre-filled department
    Navigator.pushNamed(
      context,
      AppRoutes.submitConcern,
      arguments: {
        'preSelectedDepartment': serviceData?['name'] ?? 'Registrar Services',
        'departmentId': serviceData?['id'] ?? 'registrar',
      },
    );
  }

  void _viewConcernHistory() {
    // Navigate to concern history screen
    Navigator.pushNamed(
      context,
      AppRoutes.concernHistory,
    );
  }
}
