import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../../widgets/search_header_widget.dart';
import '../../services/search_service.dart';
import './widgets/announcement_card_widget.dart';
import './widgets/department_card_widget.dart';
import './widgets/emergency_fab_widget.dart';
import './widgets/service_card_widget.dart';

class HomeDashboard extends StatefulWidget {
  const HomeDashboard({super.key});

  @override
  State<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<HomeDashboard>
    with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  // ignore: unused_field
  bool _isRefreshing = false;
  bool _showFab = true;
  
  // Search functionality
  final SearchService _searchService = SearchService();
  String _searchQuery = '';
  List<Map<String, dynamic>> _filteredDepartments = [];
  List<Map<String, dynamic>> _filteredServices = [];
  List<Map<String, dynamic>> _filteredAnnouncements = [];
  bool _isSearching = false;

  // Mock data for announcements
  final List<Map<String, dynamic>> announcements = [
    {
      "id": 1,
      "title": "Academic Calendar Update",
      "description":
          "Important changes to the academic calendar for the upcoming semester. Please review the new dates for enrollment and class schedules.",
      "category": "Academic",
      "date": "Sep 1, 2025",
      "image":
          "https://images.pexels.com/photos/267885/pexels-photo-267885.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
    },
    {
      "id": 2,
      "title": "Campus Safety Guidelines",
      "description":
          "New safety protocols have been implemented across campus. All students are required to follow these guidelines for everyone's safety.",
      "category": "Administrative",
      "date": "Aug 30, 2025",
      "image":
          "https://images.pexels.com/photos/159711/books-bookstore-book-reading-159711.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
    },
    {
      "id": 3,
      "title": "Scholarship Applications Open",
      "description":
          "Applications for academic scholarships are now open. Don't miss this opportunity to apply for financial assistance.",
      "category": "Events",
      "date": "Aug 28, 2025",
      "image":
          "https://images.pexels.com/photos/1181533/pexels-photo-1181533.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1",
    },
  ];

  // Mock data for academic departments
  final List<Map<String, dynamic>> academicDepartments = [
    {
      "id": 1,
      "title": "Information Technology",
      "description": "Computer Science & IT Programs",
      "icon": "computer",
    },
    {
      "id": 2,
      "title": "Hospitality Management",
      "description": "Hotel & Restaurant Management",
      "icon": "restaurant",
    },
    {
      "id": 3,
      "title": "Office Administration",
      "description": "Business Office Management",
      "icon": "business_center",
    },
    {
      "id": 4,
      "title": "Business Administration",
      "description": "Management & Entrepreneurship",
      "icon": "trending_up",
    },
    {
      "id": 5,
      "title": "Criminology",
      "description": "Criminal Justice Studies",
      "icon": "security",
    },
    {
      "id": 6,
      "title": "Elementary Education",
      "description": "Primary Education Programs",
      "icon": "school",
    },
    {
      "id": 7,
      "title": "Secondary Education",
      "description": "High School Teaching Programs",
      "icon": "menu_book",
    },
    {
      "id": 8,
      "title": "Computer Engineering",
      "description": "Hardware & Software Engineering",
      "icon": "memory",
    },
    {
      "id": 9,
      "title": "Tourism Management",
      "description": "Travel & Tourism Studies",
      "icon": "flight",
    },
    {
      "id": 10,
      "title": "Entrepreneurship",
      "description": "Business Innovation Programs",
      "icon": "lightbulb",
    },
    {
      "id": 11,
      "title": "Accounting Information System",
      "description": "Financial Management & Systems",
      "icon": "account_balance",
    },
    {
      "id": 12,
      "title": "Psychology",
      "description": "Behavioral Science Programs",
      "icon": "psychology",
    },
  ];

  // Mock data for student services
  final List<Map<String, dynamic>> studentServices = [
    {
      "id": 1,
      "title": "Guidance and Counseling",
      "description": "Academic & Personal Support",
      "icon": "support_agent",
      "isAvailable": true,
    },
    {
      "id": 2,
      "title": "Campus Ministry",
      "description": "Spiritual & Community Services",
      "icon": "church",
      "isAvailable": true,
    },
    {
      "id": 3,
      "title": "Student Affairs",
      "description": "Student Activities & Organizations",
      "icon": "groups",
      "isAvailable": true,
    },
    {
      "id": 4,
      "title": "Health Services",
      "description": "Medical Care & Wellness",
      "icon": "local_hospital",
      "isAvailable": true,
    },
    {
      "id": 5,
      "title": "Scholarship and Financial Assistance",
      "description": "Financial Aid Programs",
      "icon": "attach_money",
      "isAvailable": true,
    },
    {
      "id": 6,
      "title": "Career and Placement",
      "description": "Job Opportunities & Career Guidance",
      "icon": "work",
      "isAvailable": true,
    },
    {
      "id": 7,
      "title": "Registrar",
      "description": "Academic Records & Enrollment",
      "icon": "assignment",
      "isAvailable": true,
    },
    {
      "id": 8,
      "title": "Cashier",
      "description": "Payment & Financial Transactions",
      "icon": "payment",
      "isAvailable": false,
    },
    {
      "id": 9,
      "title": "Bookstore and Uniform",
      "description": "Academic Supplies & Uniforms",
      "icon": "store",
      "isAvailable": true,
    },
    {
      "id": 10,
      "title": "Prefect of Discipline",
      "description": "Student Conduct & Discipline",
      "icon": "gavel",
      "isAvailable": true,
    },
    {
      "id": 11,
      "title": "Faculty Concerns",
      "description": "Academic Staff Support",
      "icon": "person",
      "isAvailable": true,
    },
    {
      "id": 12,
      "title": "MIS",
      "description": "Management Information Systems",
      "icon": "dns",
      "isAvailable": false,
    },
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _initializeSearch();
  }
  
  void _initializeSearch() {
    _filteredDepartments = academicDepartments;
    _filteredServices = studentServices;
    _filteredAnnouncements = announcements;
  }
  
  void _onSearch(String query) {
    setState(() {
      _searchQuery = query;
      _isSearching = query.isNotEmpty;
      
      if (query.isEmpty) {
        _filteredDepartments = academicDepartments;
        _filteredServices = studentServices;
        _filteredAnnouncements = announcements;
      } else {
        _filteredDepartments = _searchService.searchDepartments(academicDepartments, query);
        _filteredServices = _searchService.searchServices(studentServices, query);
        _filteredAnnouncements = _searchService.searchAnnouncements(announcements, query);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.offset > 100 && _showFab) {
      setState(() => _showFab = false);
    } else if (_scrollController.offset <= 100 && !_showFab) {
      setState(() => _showFab = true);
    }
  }

  Future<void> _onRefresh() async {
    setState(() => _isRefreshing = true);

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    setState(() => _isRefreshing = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Content updated successfully'),
          backgroundColor: AppTheme.successGreen,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        color: AppTheme.interactiveBlue,
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            // Search Header
            SliverToBoxAdapter(
              child: SearchHeaderWidget(
                userName: 'Juan Dela Cruz',
                hintText: 'Search departments and services...',
                onSearch: _onSearch,
                onNotificationTap: () {
                  Navigator.pushNamed(context, '/announcements');
                },
                notificationCount: 3,
              ),
            ),

            // Search results indicator
            if (_isSearching)
              SliverToBoxAdapter(
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: AppTheme.interactiveBlue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.interactiveBlue.withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'search',
                        color: AppTheme.interactiveBlue,
                        size: 5.w,
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Text(
                          'Search results for "$_searchQuery"',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppTheme.interactiveBlue,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _onSearch(''),
                        child: CustomIconWidget(
                          iconName: 'close',
                          color: AppTheme.interactiveBlue,
                          size: 5.w,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            // Announcements section
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 3.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Latest Announcements',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.textPrimary,
                                ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(context, '/announcements');
                            },
                            child: Text(
                              'View All',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    color: AppTheme.interactiveBlue,
                                    fontWeight: FontWeight.w500,
                                  ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 2.h),
                    SizedBox(
                      height: 35.h,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        itemCount: _filteredAnnouncements.length,
                        itemBuilder: (context, index) {
                          return AnnouncementCardWidget(
                            announcement: _filteredAnnouncements[index],
                            onTap: () {
                              Navigator.pushNamed(context, '/announcements');
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Academic Departments section
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Academic Departments',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textPrimary,
                          ),
                    ),
                    SizedBox(height: 2.h),
                  ],
                ),
              ),
            ),

            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              sliver: SliverGrid(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.85,
                  crossAxisSpacing: 4.w,
                  mainAxisSpacing: 2.h,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    return DepartmentCardWidget(
                      department: _filteredDepartments[index],
                      onTap: () {
                        Navigator.pushNamed(
                            context, '/student-services-detail',
                            arguments: {
                              'serviceId': _mapDepartmentNameToServiceId(_filteredDepartments[index]['title']),
                              'serviceName': _filteredDepartments[index]['title'],
                            });
                      },
                      onLongPress: () {
                        _showQuickActions(context,
                            _filteredDepartments[index]['title'] as String);
                      },
                    );
                  },
                  childCount: _filteredDepartments.length,
                ),
              ),
            ),

            // Student Services section
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(4.w, 4.h, 4.w, 2.h),
                child: Text(
                  'Student Services',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                ),
              ),
            ),

            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              sliver: SliverGrid(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.8,
                  crossAxisSpacing: 4.w,
                  mainAxisSpacing: 2.h,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    return ServiceCardWidget(
                      service: _filteredServices[index],
                      onTap: () {
                        Navigator.pushNamed(
                            context, '/student-services-detail',
                            arguments: {
                              'serviceId': _mapServiceNameToServiceId(_filteredServices[index]['title']),
                              'serviceName': _filteredServices[index]['title'],
                            });
                      },
                      onLongPress: () {
                        _showQuickActions(
                            context, _filteredServices[index]['title'] as String);
                      },
                    );
                  },
                  childCount: _filteredServices.length,
                ),
              ),
            ),

            // Bottom spacing for FAB
            SliverToBoxAdapter(
              child: SizedBox(height: 10.h),
            ),
          ],
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: const CustomBottomBar(
        currentIndex: 0,
      ),

      // Emergency FAB
      floatingActionButton: AnimatedSlide(
        duration: const Duration(milliseconds: 300),
        offset: _showFab ? Offset.zero : const Offset(0, 2),
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 300),
          opacity: _showFab ? 1.0 : 0.0,
          child: EmergencyFabWidget(
            onPressed: () {
              // Emergency action handled in widget
            },
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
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
      default:
        return 'registrar'; // Default fallback
    }
  }

  String _mapServiceNameToServiceId(String serviceName) {
    // Map Bestlink College service names to service IDs
    switch (serviceName.toLowerCase()) {
      // Student Services
      case 'guidance and counseling':
        return 'guidance_counseling';
      case 'campus ministry':
        return 'campus_ministry';
      case 'student affairs':
        return 'student_affairs';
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
        return 'mis';
      default:
        return 'registrar'; // Default fallback
    }
  }

  void _showQuickActions(BuildContext context, String title) {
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
            SizedBox(height: 3.h),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
            ),
            SizedBox(height: 3.h),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'favorite_border',
                color: AppTheme.interactiveBlue,
                size: 6.w,
              ),
              title: const Text('Add to Favorites'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('$title added to favorites'),
                    backgroundColor: AppTheme.successGreen,
                  ),
                );
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'info_outline',
                color: AppTheme.interactiveBlue,
                size: 6.w,
              ),
              title: const Text('View Contact Info'),
              onTap: () {
                Navigator.pop(context);
                _showContactInfo(context, title);
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'report_problem_outlined',
                color: AppTheme.interactiveBlue,
                size: 6.w,
              ),
              title: const Text('Submit Concern'),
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

  void _showContactInfo(BuildContext context, String title) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          'Contact Information',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: AppTheme.textPrimary,
              ),
            ),
            SizedBox(height: 2.h),
            Row(
              children: [
                CustomIconWidget(
                  iconName: 'phone',
                  color: AppTheme.interactiveBlue,
                  size: 5.w,
                ),
                SizedBox(width: 2.w),
                Text(
                  '+63 912 345 6789',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
            SizedBox(height: 1.h),
            Row(
              children: [
                CustomIconWidget(
                  iconName: 'email',
                  color: AppTheme.interactiveBlue,
                  size: 5.w,
                ),
                SizedBox(width: 2.w),
                Expanded(
                  child: Text(
                    'info@bestlink.edu.ph',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: TextStyle(
                color: AppTheme.interactiveBlue,
                fontSize: 14.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
