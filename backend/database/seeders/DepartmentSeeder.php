<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Department;

class DepartmentSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $departments = [
            // Academic Departments
            [
                'name' => 'Information Technology',
                'description' => 'The Information Technology department offers comprehensive programs in computer science, software development, and IT management. We prepare students for careers in the rapidly evolving technology sector.',
                'type' => 'academic',
                'location' => 'Building A, 2nd Floor',
                'phone' => '+63 2 1234-5678',
                'email' => 'it@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'BS Information Technology',
                    'Computer Programming',
                    'Web Development',
                    'Database Management',
                    'Network Administration',
                    'IT Support Services'
                ],
                'procedures' => [
                    'Submit application form',
                    'Provide academic transcripts',
                    'Pass entrance examination',
                    'Attend interview',
                    'Complete enrollment process'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Hospitality Management',
                'description' => 'Our Hospitality Management program provides students with the skills and knowledge needed to excel in the hospitality and tourism industry.',
                'type' => 'academic',
                'location' => 'Building B, 1st Floor',
                'phone' => '+63 2 1234-5679',
                'email' => 'hospitality@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'BS Hospitality Management',
                    'Hotel Operations',
                    'Restaurant Management',
                    'Event Planning',
                    'Tourism Management',
                    'Customer Service Training'
                ],
                'procedures' => [
                    'Submit application form',
                    'Provide academic transcripts',
                    'Pass entrance examination',
                    'Attend interview',
                    'Complete enrollment process'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Office Administration',
                'description' => 'The Office Administration department prepares students for administrative roles in various organizations with focus on office management and business operations.',
                'type' => 'academic',
                'location' => 'Building C, 1st Floor',
                'phone' => '+63 2 1234-5680',
                'email' => 'officeadmin@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'BS Office Administration',
                    'Business Communication',
                    'Office Management',
                    'Records Management',
                    'Administrative Support',
                    'Business Writing'
                ],
                'procedures' => [
                    'Submit application form',
                    'Provide academic transcripts',
                    'Pass entrance examination',
                    'Attend interview',
                    'Complete enrollment process'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Business Administration',
                'description' => 'Our Business Administration program provides comprehensive business education covering management, marketing, finance, and entrepreneurship.',
                'type' => 'academic',
                'location' => 'Building D, 2nd Floor',
                'phone' => '+63 2 1234-5681',
                'email' => 'business@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'BS Business Administration',
                    'Management Studies',
                    'Marketing',
                    'Finance',
                    'Entrepreneurship',
                    'Business Planning'
                ],
                'procedures' => [
                    'Submit application form',
                    'Provide academic transcripts',
                    'Pass entrance examination',
                    'Attend interview',
                    'Complete enrollment process'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Criminology',
                'description' => 'The Criminology department offers programs focused on criminal justice, law enforcement, and public safety.',
                'type' => 'academic',
                'location' => 'Building E, 1st Floor',
                'phone' => '+63 2 1234-5682',
                'email' => 'criminology@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'BS Criminology',
                    'Criminal Justice',
                    'Law Enforcement',
                    'Forensic Science',
                    'Public Safety',
                    'Criminal Investigation'
                ],
                'procedures' => [
                    'Submit application form',
                    'Provide academic transcripts',
                    'Pass entrance examination',
                    'Attend interview',
                    'Complete enrollment process'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Elementary Education',
                'description' => 'Our Elementary Education program prepares future educators to teach in elementary schools with comprehensive pedagogical training.',
                'type' => 'academic',
                'location' => 'Building F, 2nd Floor',
                'phone' => '+63 2 1234-5683',
                'email' => 'elementary@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'Bachelor of Elementary Education',
                    'Child Development',
                    'Teaching Methods',
                    'Curriculum Development',
                    'Classroom Management',
                    'Educational Psychology'
                ],
                'procedures' => [
                    'Submit application form',
                    'Provide academic transcripts',
                    'Pass entrance examination',
                    'Attend interview',
                    'Complete enrollment process'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Secondary Education',
                'description' => 'The Secondary Education department prepares students to become effective high school teachers in various subject areas.',
                'type' => 'academic',
                'location' => 'Building F, 3rd Floor',
                'phone' => '+63 2 1234-5684',
                'email' => 'secondary@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'Bachelor of Secondary Education',
                    'Subject Specialization',
                    'Teaching Pedagogy',
                    'Assessment Methods',
                    'Educational Technology',
                    'Student Counseling'
                ],
                'procedures' => [
                    'Submit application form',
                    'Provide academic transcripts',
                    'Pass entrance examination',
                    'Attend interview',
                    'Complete enrollment process'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Computer Engineering',
                'description' => 'Our Computer Engineering program combines electrical engineering and computer science to prepare students for careers in hardware and software development.',
                'type' => 'academic',
                'location' => 'Building A, 3rd Floor',
                'phone' => '+63 2 1234-5685',
                'email' => 'computereng@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'BS Computer Engineering',
                    'Hardware Design',
                    'Software Development',
                    'Embedded Systems',
                    'Network Engineering',
                    'System Integration'
                ],
                'procedures' => [
                    'Submit application form',
                    'Provide academic transcripts',
                    'Pass entrance examination',
                    'Attend interview',
                    'Complete enrollment process'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Tourism Management',
                'description' => 'The Tourism Management program prepares students for careers in the tourism and travel industry with focus on destination management and customer service.',
                'type' => 'academic',
                'location' => 'Building B, 2nd Floor',
                'phone' => '+63 2 1234-5686',
                'email' => 'tourism@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'BS Tourism Management',
                    'Destination Management',
                    'Travel Planning',
                    'Tour Operations',
                    'Cultural Tourism',
                    'Sustainable Tourism'
                ],
                'procedures' => [
                    'Submit application form',
                    'Provide academic transcripts',
                    'Pass entrance examination',
                    'Attend interview',
                    'Complete enrollment process'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Entrepreneurship',
                'description' => 'Our Entrepreneurship program develops students\' business acumen and entrepreneurial skills to start and manage their own businesses.',
                'type' => 'academic',
                'location' => 'Building D, 1st Floor',
                'phone' => '+63 2 1234-5687',
                'email' => 'entrepreneurship@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'BS Entrepreneurship',
                    'Business Planning',
                    'Startup Development',
                    'Innovation Management',
                    'Financial Planning',
                    'Market Analysis'
                ],
                'procedures' => [
                    'Submit application form',
                    'Provide academic transcripts',
                    'Pass entrance examination',
                    'Attend interview',
                    'Complete enrollment process'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Accounting Information System',
                'description' => 'The Accounting Information System program combines accounting principles with information technology to prepare students for modern accounting careers.',
                'type' => 'academic',
                'location' => 'Building C, 2nd Floor',
                'phone' => '+63 2 1234-5688',
                'email' => 'accounting@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'BS Accounting Information System',
                    'Financial Accounting',
                    'Management Accounting',
                    'Auditing',
                    'Taxation',
                    'Accounting Software'
                ],
                'procedures' => [
                    'Submit application form',
                    'Provide academic transcripts',
                    'Pass entrance examination',
                    'Attend interview',
                    'Complete enrollment process'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Psychology',
                'description' => 'Our Psychology program provides comprehensive understanding of human behavior and mental processes, preparing students for careers in counseling and human services.',
                'type' => 'academic',
                'location' => 'Building E, 2nd Floor',
                'phone' => '+63 2 1234-5689',
                'email' => 'psychology@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'BS Psychology',
                    'Counseling Psychology',
                    'Clinical Psychology',
                    'Social Psychology',
                    'Research Methods',
                    'Psychological Assessment'
                ],
                'procedures' => [
                    'Submit application form',
                    'Provide academic transcripts',
                    'Pass entrance examination',
                    'Attend interview',
                    'Complete enrollment process'
                ],
                'is_active' => true,
            ],

            // Student Services
            [
                'name' => 'Guidance and Counseling',
                'description' => 'The Guidance and Counseling office provides comprehensive support services to help students achieve their academic and personal goals.',
                'type' => 'student_service',
                'location' => 'Building G, 1st Floor',
                'phone' => '+63 2 1234-5690',
                'email' => 'guidance@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'Academic Counseling',
                    'Career Guidance',
                    'Personal Counseling',
                    'Psychological Assessment',
                    'Crisis Intervention',
                    'Peer Counseling'
                ],
                'procedures' => [
                    'Schedule appointment',
                    'Complete intake form',
                    'Attend counseling session',
                    'Follow up as needed'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Health Services (Clinic)',
                'description' => 'Our Health Services clinic provides medical care and health education to students, faculty, and staff.',
                'type' => 'student_service',
                'location' => 'Building H, 1st Floor',
                'phone' => '+63 2 1234-5691',
                'email' => 'clinic@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'Medical Consultation',
                    'First Aid',
                    'Health Check-ups',
                    'Vaccination',
                    'Health Education',
                    'Emergency Care'
                ],
                'procedures' => [
                    'Present student ID',
                    'Fill out medical form',
                    'Wait for consultation',
                    'Follow medical advice'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Scholarship and Financial Assistance',
                'description' => 'The Scholarship and Financial Assistance office helps students access various financial aid programs and scholarships.',
                'type' => 'student_service',
                'location' => 'Building I, 1st Floor',
                'phone' => '+63 2 1234-5692',
                'email' => 'scholarship@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'Scholarship Programs',
                    'Financial Aid',
                    'Student Loans',
                    'Work-Study Programs',
                    'Tuition Payment Plans',
                    'Financial Counseling'
                ],
                'procedures' => [
                    'Submit application form',
                    'Provide required documents',
                    'Attend interview',
                    'Wait for approval'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Registrar',
                'description' => 'The Registrar\'s office handles student records, enrollment, and academic documentation.',
                'type' => 'student_service',
                'location' => 'Building J, 1st Floor',
                'phone' => '+63 2 1234-5693',
                'email' => 'registrar@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'Student Records',
                    'Enrollment Services',
                    'Transcript Requests',
                    'Diploma Issuance',
                    'Academic Certifications',
                    'Grade Inquiries'
                ],
                'procedures' => [
                    'Submit request form',
                    'Provide valid ID',
                    'Pay required fees',
                    'Wait for processing'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Library Services',
                'description' => 'Our Library Services provide access to books, digital resources, and study spaces for students and faculty.',
                'type' => 'student_service',
                'location' => 'Building K, 1st Floor',
                'phone' => '+63 2 1234-5694',
                'email' => 'library@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 8:00 PM, Saturday: 8:00 AM - 5:00 PM',
                'services' => [
                    'Book Lending',
                    'Digital Resources',
                    'Research Assistance',
                    'Study Spaces',
                    'Computer Access',
                    'Printing Services'
                ],
                'procedures' => [
                    'Present student ID',
                    'Register for library card',
                    'Follow borrowing rules',
                    'Return books on time'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'IT Services',
                'description' => 'The IT Services department provides technical support and maintains the college\'s information technology infrastructure.',
                'type' => 'student_service',
                'location' => 'Building A, 1st Floor',
                'phone' => '+63 2 1234-5695',
                'email' => 'itservices@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'Technical Support',
                    'Computer Maintenance',
                    'Network Services',
                    'Software Installation',
                    'Email Support',
                    'WiFi Access'
                ],
                'procedures' => [
                    'Submit support ticket',
                    'Describe the problem',
                    'Wait for technician',
                    'Follow instructions'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Student Affairs',
                'description' => 'The Student Affairs office coordinates student activities, organizations, and campus life programs.',
                'type' => 'student_service',
                'location' => 'Building L, 1st Floor',
                'phone' => '+63 2 1234-5696',
                'email' => 'studentaffairs@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'Student Organizations',
                    'Campus Events',
                    'Student Activities',
                    'Leadership Programs',
                    'Community Service',
                    'Student Government'
                ],
                'procedures' => [
                    'Submit activity proposal',
                    'Get approval',
                    'Coordinate with office',
                    'Execute activity'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Admissions Office',
                'description' => 'The Admissions Office handles new student applications and enrollment processes.',
                'type' => 'student_service',
                'location' => 'Building M, 1st Floor',
                'phone' => '+63 2 1234-5697',
                'email' => 'admissions@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'Application Processing',
                    'Entrance Examinations',
                    'Enrollment Assistance',
                    'Orientation Programs',
                    'Transfer Credits',
                    'International Students'
                ],
                'procedures' => [
                    'Submit application',
                    'Pay application fee',
                    'Take entrance exam',
                    'Complete enrollment'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Career Services',
                'description' => 'Our Career Services office helps students with career planning, job placement, and professional development.',
                'type' => 'student_service',
                'location' => 'Building N, 1st Floor',
                'phone' => '+63 2 1234-5698',
                'email' => 'career@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'Career Counseling',
                    'Job Placement',
                    'Resume Writing',
                    'Interview Preparation',
                    'Internship Programs',
                    'Job Fairs'
                ],
                'procedures' => [
                    'Schedule appointment',
                    'Prepare resume',
                    'Attend counseling',
                    'Apply for positions'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Disability Services',
                'description' => 'The Disability Services office provides accommodations and support for students with disabilities.',
                'type' => 'student_service',
                'location' => 'Building O, 1st Floor',
                'phone' => '+63 2 1234-5699',
                'email' => 'disability@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'Academic Accommodations',
                    'Assistive Technology',
                    'Accessibility Services',
                    'Support Groups',
                    'Advocacy',
                    'Resource Referrals'
                ],
                'procedures' => [
                    'Submit documentation',
                    'Meet with coordinator',
                    'Develop accommodation plan',
                    'Implement services'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'International Student Services',
                'description' => 'Our International Student Services office supports international students with visa, cultural, and academic needs.',
                'type' => 'student_service',
                'location' => 'Building P, 1st Floor',
                'phone' => '+63 2 1234-5700',
                'email' => 'international@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'Visa Assistance',
                    'Cultural Orientation',
                    'Academic Support',
                    'Immigration Services',
                    'Cultural Events',
                    'Language Support'
                ],
                'procedures' => [
                    'Submit required documents',
                    'Attend orientation',
                    'Meet with advisor',
                    'Follow visa requirements'
                ],
                'is_active' => true,
            ],
            [
                'name' => 'Alumni Relations',
                'description' => 'The Alumni Relations office maintains connections with graduates and organizes alumni events and programs.',
                'type' => 'student_service',
                'location' => 'Building Q, 1st Floor',
                'phone' => '+63 2 1234-5701',
                'email' => 'alumni@bestlink.edu.ph',
                'office_hours' => 'Monday - Friday: 8:00 AM - 5:00 PM',
                'services' => [
                    'Alumni Network',
                    'Reunion Events',
                    'Career Networking',
                    'Mentorship Programs',
                    'Alumni Directory',
                    'Fundraising'
                ],
                'procedures' => [
                    'Register as alumnus',
                    'Update contact information',
                    'Participate in events',
                    'Stay connected'
                ],
                'is_active' => true,
            ],
        ];

        foreach ($departments as $department) {
            Department::create($department);
        }
    }
}
