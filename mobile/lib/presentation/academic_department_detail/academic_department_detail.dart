import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/contact_information_card.dart';
import './widgets/degree_programs_section.dart';
import './widgets/department_hero_section.dart';
import './widgets/department_news_section.dart';
import './widgets/faculty_section.dart';

class AcademicDepartmentDetail extends StatefulWidget {
  const AcademicDepartmentDetail({super.key});

  @override
  State<AcademicDepartmentDetail> createState() =>
      _AcademicDepartmentDetailState();
}

class _AcademicDepartmentDetailState extends State<AcademicDepartmentDetail> {
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;

  // Mock data for the department
  final Map<String, dynamic> departmentData = {
    "name": "Information Technology Department",
    "icon": "computer",
    "heroImage":
        "https://images.unsplash.com/photo-1517077304055-6e89abbf09b0?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
    "programs": [
      {
        "id": 1,
        "name": "Bachelor of Science in Information Technology",
        "degree": "BSIT",
        "icon": "laptop_mac",
        "description":
            "The Bachelor of Science in Information Technology program is designed to provide students with comprehensive knowledge and skills in computer systems, software development, network administration, and emerging technologies. This program prepares graduates for careers in the rapidly evolving IT industry.",
        "requirements": [
          "High School Diploma or equivalent",
          "Mathematics proficiency (Algebra and Trigonometry)",
          "Basic computer literacy",
          "English proficiency",
          "Entrance examination passing score"
        ],
        "careers": [
          "Software Developer",
          "System Administrator",
          "Network Engineer",
          "Database Administrator",
          "IT Consultant",
          "Web Developer",
          "Cybersecurity Analyst"
        ]
      },
      {
        "id": 2,
        "name": "Bachelor of Science in Computer Science",
        "degree": "BSCS",
        "icon": "code",
        "description":
            "The Computer Science program focuses on the theoretical foundations of computing, algorithm design, software engineering principles, and advanced programming concepts. Students will develop strong analytical and problem-solving skills essential for technology innovation.",
        "requirements": [
          "High School Diploma with strong math background",
          "Advanced Mathematics (Calculus recommended)",
          "Logical reasoning skills",
          "Programming aptitude test",
          "Minimum GPA of 2.5"
        ],
        "careers": [
          "Software Engineer",
          "Data Scientist",
          "Machine Learning Engineer",
          "Research Scientist",
          "Technical Lead",
          "Product Manager",
          "AI Specialist"
        ]
      },
      {
        "id": 3,
        "name": "Associate in Computer Technology",
        "degree": "ACT",
        "icon": "settings",
        "description":
            "A two-year program that provides fundamental knowledge in computer hardware, software applications, basic programming, and technical support. This program is ideal for students seeking immediate entry into the IT workforce or as a stepping stone to a four-year degree.",
        "requirements": [
          "High School Diploma",
          "Basic mathematics skills",
          "Interest in technology",
          "Good communication skills",
          "Technical aptitude assessment"
        ],
        "careers": [
          "Computer Technician",
          "Help Desk Support",
          "Technical Support Specialist",
          "Hardware Technician",
          "IT Assistant",
          "System Support"
        ]
      }
    ],
    "contact": {
      "location":
          "Room 301, Main Building, Bestlink College of the Philippines",
      "phone": "+63 2 8123-4567",
      "email": "it.department@bestlink.edu.ph",
      "hours":
          "Monday - Friday: 8:00 AM - 5:00 PM\nSaturday: 8:00 AM - 12:00 PM"
    },
    "faculty": [
      {
        "id": 1,
        "name": "Dr. Maria Santos",
        "title": "Department Head & Professor",
        "photo":
            "https://images.unsplash.com/photo-1494790108755-2616b612b786?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
        "email": "maria.santos@bestlink.edu.ph",
        "specializations": [
          "Software Engineering",
          "Database Systems",
          "Project Management"
        ],
        "bio":
            "Dr. Maria Santos has over 15 years of experience in software development and academic leadership. She holds a Ph.D. in Computer Science and has published numerous research papers in software engineering and database management systems."
      },
      {
        "id": 2,
        "name": "Prof. John Rodriguez",
        "title": "Associate Professor",
        "photo":
            "https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
        "email": "john.rodriguez@bestlink.edu.ph",
        "specializations": [
          "Network Security",
          "Cybersecurity",
          "System Administration"
        ],
        "bio":
            "Prof. John Rodriguez is a certified cybersecurity expert with industry experience in network security and system administration. He brings real-world expertise to the classroom and actively researches emerging security threats."
      },
      {
        "id": 3,
        "name": "Ms. Sarah Chen",
        "title": "Assistant Professor",
        "photo":
            "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
        "email": "sarah.chen@bestlink.edu.ph",
        "specializations": ["Web Development", "Mobile Apps", "UI/UX Design"],
        "bio":
            "Ms. Sarah Chen specializes in modern web technologies and mobile application development. She has worked with several tech startups and brings cutting-edge industry practices to her teaching methodology."
      },
      {
        "id": 4,
        "name": "Mr. David Kim",
        "title": "Instructor",
        "photo":
            "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
        "email": "david.kim@bestlink.edu.ph",
        "specializations": [
          "Data Analytics",
          "Machine Learning",
          "Python Programming"
        ],
        "bio":
            "Mr. David Kim is a data science enthusiast with expertise in machine learning algorithms and statistical analysis. He helps students understand complex data concepts through practical, hands-on projects."
      }
    ],
    "news": [
      {
        "id": 1,
        "title": "New AI Laboratory Opens for Student Research",
        "summary":
            "The IT Department unveils a state-of-the-art artificial intelligence laboratory equipped with high-performance computing resources for advanced student projects and research initiatives.",
        "category": "Academic",
        "author": "Dr. Maria Santos",
        "timestamp": DateTime.now().subtract(const Duration(hours: 6)),
        "isBookmarked": false
      },
      {
        "id": 2,
        "title": "Industry Partnership with TechCorp Philippines",
        "summary":
            "Bestlink College IT Department announces a strategic partnership with TechCorp Philippines to provide internship opportunities and job placement for graduating students.",
        "category": "Announcement",
        "author": "Prof. John Rodriguez",
        "timestamp": DateTime.now().subtract(const Duration(days: 2)),
        "isBookmarked": true
      },
      {
        "id": 3,
        "title": "Cybersecurity Workshop Registration Deadline",
        "summary":
            "Final reminder for students to register for the upcoming cybersecurity workshop. Limited slots available for hands-on training with industry experts.",
        "category": "Deadline",
        "author": "Ms. Sarah Chen",
        "timestamp": DateTime.now().subtract(const Duration(days: 5)),
        "isBookmarked": false
      }
    ]
  };

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: RefreshIndicator(
        onRefresh: _refreshData,
        color: AppTheme.interactiveBlue,
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            // Custom App Bar
            SliverAppBar(
              expandedHeight: 25.h,
              floating: false,
              pinned: true,
              backgroundColor: AppTheme.primaryNavy,
              foregroundColor: AppTheme.cardWhite,
              leading: IconButton(
                icon: CustomIconWidget(
                  iconName: 'arrow_back_ios',
                  color: AppTheme.cardWhite,
                  size: 5.w,
                ),
                onPressed: () => Navigator.pop(context),
              ),
              actions: [
                IconButton(
                  icon: CustomIconWidget(
                    iconName: 'share',
                    color: AppTheme.cardWhite,
                    size: 5.w,
                  ),
                  onPressed: _shareDepartmentInfo,
                ),
                IconButton(
                  icon: CustomIconWidget(
                    iconName: 'bookmark_border',
                    color: AppTheme.cardWhite,
                    size: 5.w,
                  ),
                  onPressed: _bookmarkDepartment,
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                background: DepartmentHeroSection(
                  departmentName: departmentData['name'] as String,
                  departmentIcon: departmentData['icon'] as String,
                  heroImageUrl: departmentData['heroImage'] as String,
                ),
              ),
            ),

            // Content
            SliverToBoxAdapter(
              child: _isLoading
                  ? _buildLoadingState()
                  : Column(
                      children: [
                        SizedBox(height: 2.h),

                        // Degree Programs Section
                        DegreeProgramsSection(
                          programs: (departmentData['programs'] as List)
                              .cast<Map<String, dynamic>>(),
                        ),

                        // Contact Information Card
                        ContactInformationCard(
                          contactInfo:
                              departmentData['contact'] as Map<String, dynamic>,
                        ),

                        // Faculty Section
                        FacultySection(
                          facultyMembers: (departmentData['faculty'] as List)
                              .cast<Map<String, dynamic>>(),
                        ),

                        // Department News Section
                        DepartmentNewsSection(
                          newsItems: (departmentData['news'] as List)
                              .cast<Map<String, dynamic>>(),
                        ),

                        SizedBox(height: 10.h), // Space for FAB
                      ],
                    ),
            ),
          ],
        ),
      ),

      // Floating Action Button for Quick Contact
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showContactOptions,
        backgroundColor: AppTheme.interactiveBlue,
        foregroundColor: AppTheme.cardWhite,
        icon: CustomIconWidget(
          iconName: 'contact_support',
          color: AppTheme.cardWhite,
          size: 5.w,
        ),
        label: Text(
          'Contact Department',
          style: theme.textTheme.labelLarge?.copyWith(
            color: AppTheme.cardWhite,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Container(
      height: 50.h,
      child: const Center(
        child: CircularProgressIndicator(
          color: AppTheme.interactiveBlue,
        ),
      ),
    );
  }

  Future<void> _refreshData() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
    });

    Fluttertoast.showToast(
      msg: "Department information updated",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.successGreen,
      textColor: AppTheme.cardWhite,
    );
  }

  void _shareDepartmentInfo() {
    Fluttertoast.showToast(
      msg: "Sharing department information...",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.interactiveBlue,
      textColor: AppTheme.cardWhite,
    );
  }

  void _bookmarkDepartment() {
    Fluttertoast.showToast(
      msg: "Department bookmarked",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.warningAmber,
      textColor: AppTheme.textPrimary,
    );
  }

  void _showContactOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 10.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: AppTheme.borderSubtle,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              'Contact Department',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            SizedBox(height: 2.h),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'phone',
                color: AppTheme.successGreen,
                size: 6.w,
              ),
              title: const Text('Call Department'),
              subtitle: Text(departmentData['contact']['phone'] as String),
              onTap: () {
                Navigator.pop(context);
                _makePhoneCall();
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'email',
                color: AppTheme.interactiveBlue,
                size: 6.w,
              ),
              title: const Text('Send Email'),
              subtitle: Text(departmentData['contact']['email'] as String),
              onTap: () {
                Navigator.pop(context);
                _sendEmail();
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'location_on',
                color: AppTheme.emergencyRed,
                size: 6.w,
              ),
              title: const Text('Visit Office'),
              subtitle: const Text('Get directions to department'),
              onTap: () {
                Navigator.pop(context);
                _getDirections();
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'help_outline',
                color: AppTheme.primaryNavy,
                size: 6.w,
              ),
              title: const Text('Submit Inquiry'),
              subtitle: const Text('Send a question or concern'),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/submit-concern');
              },
            ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }

  void _makePhoneCall() {
    Fluttertoast.showToast(
      msg: "Calling department...",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.successGreen,
      textColor: AppTheme.cardWhite,
    );
  }

  void _sendEmail() {
    Fluttertoast.showToast(
      msg: "Opening email application...",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.interactiveBlue,
      textColor: AppTheme.cardWhite,
    );
  }

  void _getDirections() {
    Fluttertoast.showToast(
      msg: "Opening maps for directions...",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.emergencyRed,
      textColor: AppTheme.cardWhite,
    );
  }
}
