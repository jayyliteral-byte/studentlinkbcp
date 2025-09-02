import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../core/app_export.dart';
import '../../widgets/custom_bottom_bar.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<Map<String, dynamic>> _notifications = [
    {
      'id': 1,
      'title': 'New Announcement',
      'message': 'Academic calendar has been updated for the upcoming semester.',
      'time': '30 minutes ago',
      'isRead': false,
      'type': 'academic',
      'icon': 'school',
      'color': AppTheme.interactiveBlue,
    },
    {
      'id': 2,
      'title': 'Enrollment Reminder',
      'message': 'Don\'t forget to complete your enrollment process by Friday.',
      'time': '2 hours ago',
      'isRead': false,
      'type': 'enrollment',
      'icon': 'assignment',
      'color': AppTheme.warningOrange,
    },
    {
      'id': 3,
      'title': 'System Maintenance',
      'message': 'Student portal will be under maintenance tomorrow from 2-4 AM.',
      'time': '5 hours ago',
      'isRead': true,
      'type': 'system',
      'icon': 'build',
      'color': AppTheme.textSecondary,
    },
    {
      'id': 4,
      'title': 'Scholarship Update',
      'message': 'Your scholarship application status has been updated.',
      'time': '1 day ago',
      'isRead': true,
      'type': 'financial',
      'icon': 'account_balance',
      'color': AppTheme.successGreen,
    },
    {
      'id': 5,
      'title': 'Health Services',
      'message': 'Your medical clearance is ready for pickup at the clinic.',
      'time': '2 days ago',
      'isRead': false,
      'type': 'health',
      'icon': 'local_hospital',
      'color': AppTheme.emergencyRed,
    },
    {
      'id': 6,
      'title': 'Library Notice',
      'message': 'Overdue books reminder: Please return your borrowed books.',
      'time': '3 days ago',
      'isRead': true,
      'type': 'library',
      'icon': 'library_books',
      'color': AppTheme.primaryNavy,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      appBar: AppBar(
        backgroundColor: AppTheme.cardWhite,
        elevation: 0,
        title: Text(
          'Notifications',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            color: AppTheme.primaryNavy,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                for (var notification in _notifications) {
                  notification['isRead'] = true;
                }
              });
            },
            icon: CustomIconWidget(
              iconName: 'check_all',
              color: AppTheme.primaryNavy,
              size: 6.w,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter tabs
          Container(
            height: 6.h,
            margin: EdgeInsets.symmetric(vertical: 2.h),
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              children: [
                _buildFilterChip('All', true),
                SizedBox(width: 3.w),
                _buildFilterChip('Unread', false),
                SizedBox(width: 3.w),
                _buildFilterChip('Academic', false),
                SizedBox(width: 3.w),
                _buildFilterChip('System', false),
              ],
            ),
          ),
          
          // Notifications list
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              itemCount: _notifications.length,
              itemBuilder: (context, index) {
                final notification = _notifications[index];
                return _buildNotificationCard(notification);
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomBar(
        currentIndex: 2,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/home-dashboard');
              break;
            case 1:
              Navigator.pushReplacementNamed(context, '/messages');
              break;
            case 2:
              // Already on notifications
              break;
            case 3:
              Navigator.pushReplacementNamed(context, '/profile');
              break;
          }
        },
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.interactiveBlue : AppTheme.cardWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? AppTheme.interactiveBlue : AppTheme.borderSubtle,
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: isSelected ? AppTheme.cardWhite : AppTheme.textSecondary,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
        ),
      ),
    );
  }

  Widget _buildNotificationCard(Map<String, dynamic> notification) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      decoration: BoxDecoration(
        color: AppTheme.cardWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: notification['isRead'] ? AppTheme.borderSubtle : notification['color'],
          width: notification['isRead'] ? 1 : 2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowColor,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: EdgeInsets.all(4.w),
        leading: Container(
          width: 12.w,
          height: 12.w,
          decoration: BoxDecoration(
            color: notification['color'].withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            _getIconData(notification['icon']),
            color: notification['color'],
            size: 6.w,
          ),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                notification['title'],
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: notification['isRead'] ? FontWeight.w400 : FontWeight.w600,
                ),
              ),
            ),
            if (!notification['isRead'])
              Container(
                width: 2.w,
                height: 2.w,
                decoration: BoxDecoration(
                  color: notification['color'],
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 1.h),
            Text(
              notification['message'],
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondary,
                fontWeight: notification['isRead'] ? FontWeight.w400 : FontWeight.w500,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 1.h),
            Text(
              notification['time'],
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.textSecondary,
                fontSize: 12,
              ),
            ),
          ],
        ),
        onTap: () {
          setState(() {
            notification['isRead'] = true;
          });
          // Navigate to notification detail or related screen
        },
      ),
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'school':
        return Icons.school;
      case 'assignment':
        return Icons.assignment;
      case 'build':
        return Icons.build;
      case 'account_balance':
        return Icons.account_balance;
      case 'local_hospital':
        return Icons.local_hospital;
      case 'library_books':
        return Icons.library_books;
      default:
        return Icons.notifications;
    }
  }
}
