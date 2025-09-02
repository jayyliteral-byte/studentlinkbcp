import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/announcement_card.dart';
import './widgets/empty_state_widget.dart';
import './widgets/filter_chips.dart';
import './widgets/search_bar_widget.dart';

class Announcements extends StatefulWidget {
  const Announcements({super.key});

  @override
  State<Announcements> createState() => _AnnouncementsState();
}

class _AnnouncementsState extends State<Announcements> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  String _selectedCategory = 'All Campus';
  String _searchQuery = '';
  bool _isLoading = false;
  // This field is toggled in refresh logic. Analyzer may mark it unused in some flows.
  // ignore: unused_field
  bool _isRefreshing = false;
  DateTime _lastUpdated = DateTime.now();

  final List<String> _categories = [
    'All Campus',
    'Academic',
    'Events',
    'Services',
    'Emergency'
  ];

  final List<String> _searchSuggestions = [
    'enrollment',
    'graduation',
    'scholarship',
    'events',
    'academic calendar'
  ];

  // Mock announcements data
  final List<Map<String, dynamic>> _allAnnouncements = [
    {
      "id": 1,
      "title": "Final Examination Schedule Released",
      "preview":
          "The final examination schedule for the current semester has been released. Please check your student portal for detailed information about exam dates and venues.",
      "fullContent":
          """The final examination schedule for the current semester has been officially released and is now available on the student portal. Key Information: • Examination period: December 4-15, 2023 • Venue assignments will be posted 48 hours before each exam • Students must bring valid ID and examination permit • Late arrivals (15+ minutes) will not be permitted to take the exam Please ensure you check your individual schedule and prepare accordingly. For any concerns regarding the schedule, contact the Registrar's Office immediately. Good luck with your examinations!""",
      "date": "Nov 28, 2023",
      "department": "Academic Affairs",
      "category": "Academic",
      "priority": "urgent",
      "isRead": false,
      "hasImage": false,
      "hasAction": true,
      "actionText": "View Schedule"
    },
    {
      "id": 2,
      "title": "Christmas Party and Awards Night 2023",
      "preview":
          "Join us for our annual Christmas celebration and awards ceremony on December 20, 2023, at the Main Auditorium. Registration is now open for all students and faculty.",
      "fullContent":
          """We cordially invite all students, faculty, and staff to our Annual Christmas Party and Awards Night 2023! Event Details: 📅 Date: December 20, 2023 🕕 Time: 6:00 PM - 10:00 PM 📍 Venue: Main Auditorium 👔 Dress Code: Semi-formal Program Highlights: • Recognition of outstanding students and faculty • Cultural performances by student organizations • Dinner and fellowship • Raffle prizes and giveaways • Live entertainment Registration is required and closes on December 15. Please register through the Student Affairs Office or online portal. Let's celebrate the year's achievements together!""",
      "date": "Nov 25, 2023",
      "department": "Student Affairs",
      "category": "Events",
      "priority": "normal",
      "isRead": true,
      "hasImage": true,
      "imageUrl":
          "https://images.pexels.com/photos/1190298/pexels-photo-1190298.jpeg?auto=compress&cs=tinysrgb&w=800",
      "hasAction": true,
      "actionText": "Register Now"
    },
    {
      "id": 3,
      "title": "Library Extended Hours During Finals",
      "preview":
          "The library will extend its operating hours during the final examination period to provide students with additional study space and resources.",
      "fullContent":
          """To support students during the final examination period, the library will be extending its operating hours. Extended Schedule (December 1-15, 2023): • Monday - Friday: 7:00 AM - 11:00 PM • Saturday: 8:00 AM - 10:00 PM • Sunday: 9:00 AM - 9:00 PM Additional Services: • 24/7 online database access • Extended computer lab hours • Group study rooms available for reservation • Printing and scanning services • Research assistance from librarians Please bring your student ID for entry. Food and drinks are not allowed in the library premises. Study well and good luck with your finals!""",
      "date": "Nov 27, 2023",
      "department": "Library Services",
      "category": "Services",
      "priority": "normal",
      "isRead": false,
      "hasImage": false,
      "hasAction": false
    },
    {
      "id": 4,
      "title": "Scholarship Application Deadline Extended",
      "preview":
          "The deadline for scholarship applications for the next semester has been extended to December 10, 2023. Don't miss this opportunity for financial assistance.",
      "fullContent":
          """Great news! We are extending the scholarship application deadline to give more students the opportunity to apply for financial assistance. New Deadline: December 10, 2023 Available Scholarships: • Academic Excellence Scholarship (GPA 3.5+) • Financial Need-Based Scholarship • Leadership and Community Service Scholarship • Sports and Cultural Scholarship • Indigenous Peoples Scholarship Required Documents: • Completed application form • Official transcript of records • Certificate of enrollment • Income tax return or certificate of indigency • Recommendation letters (2) • Essay on chosen topic Submit all requirements to the Scholarship Office or through the online portal. Incomplete applications will not be processed. For questions, contact the Financial Aid Office at scholarship@bestlink.edu.ph""",
      "date": "Nov 26, 2023",
      "department": "Financial Aid",
      "category": "Academic",
      "priority": "normal",
      "isRead": false,
      "hasImage": false,
      "hasAction": true,
      "actionText": "Apply Now"
    },
    {
      "id": 5,
      "title": "Campus Security Alert - Parking Regulations",
      "preview":
          "Important reminder about campus parking regulations. Unauthorized vehicles will be towed starting December 1, 2023. Please ensure proper registration.",
      "fullContent":
          """IMPORTANT SECURITY NOTICE Effective December 1, 2023, the campus security will strictly implement parking regulations to ensure safety and order within the campus premises. Parking Guidelines: • All vehicles must display valid parking permits • Student parking: Designated areas only • Faculty/Staff parking: Reserved sections • Visitor parking: Main gate registration required • No parking in fire lanes or emergency exits Violations and Penalties: • First offense: Warning notice • Second offense: \$500 fine • Third offense: Vehicle towing at owner's expense • Repeated violations: Parking privilege suspension To obtain parking permits: • Students: Student Affairs Office • Faculty/Staff: Human Resources • Visitors: Security Office at main gate For concerns, contact Campus Security at ext. 123 or security@bestlink.edu.ph Your cooperation ensures everyone's safety and convenience.""",
      "date": "Nov 24, 2023",
      "department": "Campus Security",
      "category": "Emergency",
      "priority": "urgent",
      "isRead": true,
      "hasImage": false,
      "hasAction": false
    },
    {
      "id": 6,
      "title": "New Online Learning Platform Launch",
      "preview":
          "Bestlink College is launching a new online learning platform to enhance digital education. Training sessions will be conducted for all students and faculty.",
      "fullContent":
          """We are excited to announce the launch of our new Online Learning Platform - BestLearn Portal! Platform Features: • Interactive video lectures • Real-time virtual classrooms • Assignment submission system • Grade tracking and analytics • Discussion forums • Mobile app compatibility Training Schedule: • Students: December 5-8, 2023 • Faculty: December 1-4, 2023 • IT Support: Available 24/7 during transition Access Information: • Website: learn.bestlink.edu.ph • Login: Use your student/employee ID • Password: Temporary password sent via email • Mobile App: Download from App Store/Play Store Benefits: • Flexible learning schedules • Access to recorded lectures • Enhanced student-teacher interaction • Improved assignment management • Better academic performance tracking For technical support, contact IT Help Desk at ithelp@bestlink.edu.ph or call ext. 456.""",
      "date": "Nov 23, 2023",
      "department": "Information Technology",
      "category": "Academic",
      "priority": "normal",
      "isRead": false,
      "hasImage": true,
      "imageUrl":
          "https://images.pexels.com/photos/4144923/pexels-photo-4144923.jpeg?auto=compress&cs=tinysrgb&w=800",
      "hasAction": true,
      "actionText": "Access Platform"
    }
  ];

  List<Map<String, dynamic>> get _filteredAnnouncements {
    List<Map<String, dynamic>> filtered = _allAnnouncements;

    // Filter by category
    if (_selectedCategory != 'All Campus') {
      filtered = filtered
          .where(
              (announcement) => announcement['category'] == _selectedCategory)
          .toList();
    }

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((announcement) {
        final title = (announcement['title'] as String).toLowerCase();
        final preview = (announcement['preview'] as String).toLowerCase();
        final content = (announcement['fullContent'] as String).toLowerCase();
        final query = _searchQuery.toLowerCase();

        return title.contains(query) ||
            preview.contains(query) ||
            content.contains(query);
      }).toList();
    }

    return filtered;
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _loadAnnouncements();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _loadMoreAnnouncements();
    }
  }

  Future<void> _loadAnnouncements() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 800));

    setState(() {
      _isLoading = false;
      _lastUpdated = DateTime.now();
    });
  }

  Future<void> _loadMoreAnnouncements() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    // Simulate loading more data
    await Future.delayed(const Duration(milliseconds: 500));

    setState(() {
      _isLoading = false;
    });
  }

  Future<void> _refreshAnnouncements() async {
    setState(() {
      _isRefreshing = true;
    });

    // Simulate refresh
    await Future.delayed(const Duration(milliseconds: 1000));

    setState(() {
      _isRefreshing = false;
      _lastUpdated = DateTime.now();
    });
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
    });
  }

  void _onCategorySelected(String category) {
    setState(() {
      _selectedCategory = category;
    });
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
    });
  }

  void _showSavedAnnouncements() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Saved announcements feature coming soon!'),
        action: SnackBarAction(
          label: 'OK',
          onPressed: () {},
        ),
      ),
    );
  }

  void _shareAnnouncement(Map<String, dynamic> announcement) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing: ${announcement['title']}'),
        action: SnackBarAction(
          label: 'OK',
          onPressed: () {},
        ),
      ),
    );
  }

  void _saveAnnouncement(Map<String, dynamic> announcement) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Saved: ${announcement['title']}'),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () {},
        ),
      ),
    );
  }

  void _markAsRead(Map<String, dynamic> announcement) {
    setState(() {
      announcement['isRead'] = true;
    });
  }

  void _setReminder(Map<String, dynamic> announcement) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Set Reminder'),
        content: Text('Set a reminder for: ${announcement['title']}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Reminder set successfully!'),
                ),
              );
            },
            child: const Text('Set Reminder'),
          ),
        ],
      ),
    );
  }

  Widget _buildLastUpdated() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Text(
        'Last updated: ${_lastUpdated.hour.toString().padLeft(2, '0')}:${_lastUpdated.minute.toString().padLeft(2, '0')}',
        style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
          color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Container(
      padding: EdgeInsets.all(4.w),
      child: const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredAnnouncements = _filteredAnnouncements;

    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Campus Announcements'),
        backgroundColor: AppTheme.lightTheme.colorScheme.primary,
        foregroundColor: AppTheme.lightTheme.colorScheme.onPrimary,
        elevation: 2,
        actions: [
          IconButton(
            icon: CustomIconWidget(
              iconName: 'search',
              color: AppTheme.lightTheme.colorScheme.onPrimary,
              size: 24,
            ),
            onPressed: () {
              // Focus on search bar
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            SearchBarWidget(
              controller: _searchController,
              onChanged: _onSearchChanged,
              onClear: _clearSearch,
            ),
            FilterChips(
              categories: _categories,
              selectedCategory: _selectedCategory,
              onCategorySelected: _onCategorySelected,
            ),
            _buildLastUpdated(),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _refreshAnnouncements,
                child: filteredAnnouncements.isEmpty
                    ? _searchQuery.isNotEmpty
                        ? EmptyStateWidget(
                            title: 'No Results Found',
                            subtitle:
                                'Try adjusting your search terms or browse different categories.',
                            suggestions: _searchSuggestions,
                            actionText: 'Clear Search',
                            onAction: _clearSearch,
                          )
                        : EmptyStateWidget(
                            title: 'No Announcements',
                            subtitle:
                                'There are no announcements in this category at the moment.',
                            actionText: 'Refresh',
                            onAction: _refreshAnnouncements,
                          )
                    : ListView.builder(
                        controller: _scrollController,
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemCount:
                            filteredAnnouncements.length + (_isLoading ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index == filteredAnnouncements.length) {
                            return _buildLoadingIndicator();
                          }

                          final announcement = filteredAnnouncements[index];
                          return AnnouncementCard(
                            announcement: announcement,
                            onShare: () => _shareAnnouncement(announcement),
                            onSave: () => _saveAnnouncement(announcement),
                            onMarkAsRead: () => _markAsRead(announcement),
                            onSetReminder: () => _setReminder(announcement),
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showSavedAnnouncements,
        backgroundColor: AppTheme.lightTheme.colorScheme.primary,
        foregroundColor: AppTheme.lightTheme.colorScheme.onPrimary,
        child: CustomIconWidget(
          iconName: 'bookmark',
          color: AppTheme.lightTheme.colorScheme.onPrimary,
          size: 24,
        ),
      ),
    );
  }
}
