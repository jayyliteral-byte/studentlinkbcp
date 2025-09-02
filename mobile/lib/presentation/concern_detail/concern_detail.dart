import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../routes/app_routes.dart';
import './widgets/action_buttons_widget.dart';
import './widgets/communication_thread_widget.dart';
import './widgets/concern_info_widget.dart';
import './widgets/status_timeline_widget.dart';

class ConcernDetail extends StatefulWidget {
  const ConcernDetail({super.key});

  @override
  State<ConcernDetail> createState() => _ConcernDetailState();
}

class _ConcernDetailState extends State<ConcernDetail> {
  String? concernId;
  Map<String, dynamic>? concernData;
  bool _isLoading = true;

  // Mock data - In real implementation, fetch from API
  final Map<String, dynamic> _mockConcernData = {
    'id': 'C001',
    'title': 'Library WiFi Connection Issues',
    'description':
        'Internet connectivity problems in the library study area affecting research work. Students are unable to access online resources and complete their assignments properly.',
    'department': 'IT Services',
    'category': 'Technical Issue',
    'status': 'In Progress',
    'priority': 'Medium',
    'submissionDate': '2025-01-15 10:30 AM',
    'lastUpdate': '2025-01-16 02:15 PM',
    'assignedTo': 'John Smith - IT Technician',
    'attachments': [
      {
        'name': 'wifi_issue_screenshot.jpg',
        'type': 'image',
        'url': 'https://via.placeholder.com/300x200',
      },
    ],
    'statusHistory': [
      {
        'status': 'Submitted',
        'date': '2025-01-15 10:30 AM',
        'message': 'Your concern has been submitted successfully.',
        'staff': null,
      },
      {
        'status': 'Assigned',
        'date': '2025-01-15 02:45 PM',
        'message': 'Concern has been assigned to IT Services team.',
        'staff': 'Admin Office',
      },
      {
        'status': 'In Progress',
        'date': '2025-01-16 09:15 AM',
        'message':
            'We are investigating the WiFi connectivity issues in the library area.',
        'staff': 'John Smith - IT Technician',
      },
    ],
    'communications': [
      {
        'id': '1',
        'sender': 'student',
        'message':
            'The WiFi has been down for 3 days now. This is affecting our research work.',
        'timestamp': '2025-01-16 11:30 AM',
        'attachments': [],
      },
      {
        'id': '2',
        'sender': 'staff',
        'staffName': 'John Smith',
        'staffRole': 'IT Technician',
        'message':
            'Thank you for the additional details. We have identified the issue with the main router and are working on a solution. We expect to have this resolved by tomorrow.',
        'timestamp': '2025-01-16 02:15 PM',
        'attachments': [],
      },
    ],
  };

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadConcernDetails();
    });
  }

  void _loadConcernDetails() {
    setState(() => _isLoading = true);

    // Get concern ID from arguments
    final args = ModalRoute.of(context)?.settings.arguments;
    concernId = args as String? ?? 'C001';

    // Simulate API call
    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        concernData = _mockConcernData;
        _isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: CustomAppBar(
        title: concernId ?? 'Concern Details',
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
              _showMoreOptionsBottomSheet(context);
            },
            icon: CustomIconWidget(
              iconName: 'more_vert',
              color: colorScheme.onPrimary,
              size: 24,
            ),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : concernData == null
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
                        'Concern not found',
                        style: theme.textTheme.headlineSmall,
                      ),
                    ],
                  ),
                )
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      // Status Timeline
                      StatusTimelineWidget(
                        statusHistory: List<Map<String, dynamic>>.from(
                          concernData!['statusHistory'] ?? [],
                        ),
                      ),

                      SizedBox(height: 2.h),

                      // Concern Information
                      ConcernInfoWidget(concernData: concernData!),

                      SizedBox(height: 2.h),

                      // Communication Thread
                      CommunicationThreadWidget(
                        communications: List<Map<String, dynamic>>.from(
                          concernData!['communications'] ?? [],
                        ),
                        onAddFollowUp: _showAddFollowUpDialog,
                      ),

                      SizedBox(height: 2.h),

                      // Related Services Section
                      _buildRelatedServices(context),

                      SizedBox(height: 2.h),

                      // Action Buttons
                      ActionButtonsWidget(
                        concernData: concernData!,
                        onContactDepartment: _contactDepartment,
                        onRateResolution: _showRatingDialog,
                      ),

                      SizedBox(height: 4.h),
                    ],
                  ),
                ),
    );
  }

  Widget _buildRelatedServices(BuildContext context) {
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
              Row(
                children: [
                  CustomIconWidget(
                    iconName: 'business',
                    color: colorScheme.primary,
                    size: 20,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    'Related Services',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 2.h),
              Text(
                'Learn more about ${concernData!['department']} services and how they can help you.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              SizedBox(height: 2.h),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.studentServicesDetail,
                      arguments: {
                        'serviceId': _getServiceIdFromDepartment(concernData!['department']),
                        'serviceName': concernData!['department'],
                      },
                    );
                  },
                  icon: CustomIconWidget(
                    iconName: 'info_outline',
                    color: colorScheme.onPrimary,
                    size: 16,
                  ),
                  label: Text(
                    'View ${concernData!['department']} Services',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: colorScheme.onPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorScheme.primary,
                    padding: EdgeInsets.symmetric(vertical: 1.5.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getServiceIdFromDepartment(String department) {
    // Map Bestlink College department names to service IDs
    switch (department.toLowerCase()) {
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
      
      // Student Services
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
        return 'registrar'; // Default to registrar
    }
  }

  void _showMoreOptionsBottomSheet(BuildContext context) {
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
            Container(
              width: 10.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: colorScheme.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 2.h),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'share',
                color: colorScheme.onSurface,
                size: 24,
              ),
              title: Text('Share Concern'),
              onTap: () {
                Navigator.pop(context);
                // Implement share functionality
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'flag',
                color: colorScheme.error,
                size: 24,
              ),
              title: Text('Report Issue'),
              onTap: () {
                Navigator.pop(context);
                // Implement report functionality
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showAddFollowUpDialog() {
    final TextEditingController messageController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add Follow-up'),
        content: TextField(
          controller: messageController,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'Enter your follow-up message...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // Implement follow-up submission
              Navigator.pop(context);
            },
            child: Text('Send'),
          ),
        ],
      ),
    );
  }

  void _contactDepartment() {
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
              'Contact ${concernData!['department']}',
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
              title: Text('Call Department'),
              subtitle: Text('+63 123 456 7890'),
              onTap: () {
                // Implement call functionality
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'email',
                color: colorScheme.primary,
                size: 24,
              ),
              title: Text('Send Email'),
              subtitle: Text('itservices@university.edu'),
              onTap: () {
                // Implement email functionality
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'location_on',
                color: colorScheme.primary,
                size: 24,
              ),
              title: Text('Visit Office'),
              subtitle: Text('Main Building, Room 102'),
              onTap: () {
                // Show location or directions
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showRatingDialog() {
    int rating = 5;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text('Rate Resolution'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('How satisfied are you with the resolution?'),
              SizedBox(height: 2.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  return IconButton(
                    onPressed: () => setState(() => rating = index + 1),
                    icon: Icon(
                      index < rating ? Icons.star : Icons.star_border,
                      color: AppTheme.warningAmber,
                      size: 32,
                    ),
                  );
                }),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                // Submit rating
                Navigator.pop(context);
              },
              child: Text('Submit Rating'),
            ),
          ],
        ),
      ),
    );
  }
}
