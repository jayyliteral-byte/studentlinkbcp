import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../../core/app_export.dart';
import '../../widgets/custom_bottom_bar.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final Map<String, dynamic> _userProfile = {
    'name': 'Juan Dela Cruz',
    'studentId': '2024-001234',
    'course': 'BS Information Technology',
    'year': '3rd Year',
    'email': 'juan.delacruz@bestlink.edu.ph',
    'phone': '+63 912 345 6789',
    'address': 'Quezon City, Philippines',
    'avatar': 'https://images.pexels.com/photos/267885/pexels-photo-267885.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1',
    'gpa': '1.25',
    'units': '24',
    'status': 'Regular',
  };

  final List<Map<String, dynamic>> _profileOptions = [
    {
      'title': 'Academic Records',
      'subtitle': 'View grades, transcripts, and academic history',
      'icon': 'school',
      'color': AppTheme.interactiveBlue,
      'route': '/academic-records',
    },
    {
      'title': 'Enrollment',
      'subtitle': 'Manage your enrollment and course registration',
      'icon': 'assignment',
      'color': AppTheme.successGreen,
      'route': '/enrollment',
    },
    {
      'title': 'Scholarship',
      'subtitle': 'View scholarship status and applications',
      'icon': 'account_balance',
      'color': AppTheme.warningOrange,
      'route': '/scholarship',
    },
    {
      'title': 'Health Records',
      'subtitle': 'Medical clearance and health information',
      'icon': 'local_hospital',
      'color': AppTheme.emergencyRed,
      'route': '/health-records',
    },
    {
      'title': 'Settings',
      'subtitle': 'Account settings and preferences',
      'icon': 'settings',
      'color': AppTheme.textSecondary,
      'route': '/settings',
    },
    {
      'title': 'Help & Support',
      'subtitle': 'Get help and contact support',
      'icon': 'help',
      'color': AppTheme.primaryNavy,
      'route': '/help',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: CustomScrollView(
        slivers: [
          // Profile header
          SliverAppBar(
            expandedHeight: 30.h,
            floating: false,
            pinned: true,
            backgroundColor: AppTheme.primaryNavy,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppTheme.primaryNavy,
                      AppTheme.primaryNavy.withValues(alpha: 0.8),
                    ],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.all(4.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Profile picture
                        CircleAvatar(
                          radius: 12.w,
                          backgroundImage: NetworkImage(_userProfile['avatar']),
                          backgroundColor: AppTheme.cardWhite,
                        ),
                        SizedBox(height: 2.h),
                        
                        // Name and student ID
                        Text(
                          _userProfile['name'],
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: AppTheme.cardWhite,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 0.5.h),
                        Text(
                          _userProfile['studentId'],
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppTheme.cardWhite.withValues(alpha: 0.8),
                          ),
                        ),
                        SizedBox(height: 1.h),
                        
                        // Course and year
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                          decoration: BoxDecoration(
                            color: AppTheme.cardWhite.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${_userProfile['course']} • ${_userProfile['year']}',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppTheme.cardWhite,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          
          // Academic info cards
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(4.w),
              child: Row(
                children: [
                  Expanded(
                    child: _buildInfoCard('GPA', _userProfile['gpa'], AppTheme.successGreen),
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: _buildInfoCard('Units', _userProfile['units'], AppTheme.interactiveBlue),
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: _buildInfoCard('Status', _userProfile['status'], AppTheme.warningOrange),
                  ),
                ],
              ),
            ),
          ),
          
          // Profile options
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final option = _profileOptions[index];
                return _buildProfileOption(option);
              },
              childCount: _profileOptions.length,
            ),
          ),
          
          // Logout button
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(4.w),
              child: Container(
                width: double.infinity,
                height: 6.h,
                decoration: BoxDecoration(
                  color: AppTheme.emergencyRed,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextButton(
                  onPressed: () {
                    _showLogoutDialog();
                  },
                  child: Text(
                    'Logout',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppTheme.cardWhite,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomBar(
        currentIndex: 3,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/home-dashboard');
              break;
            case 1:
              Navigator.pushReplacementNamed(context, '/messages');
              break;
            case 2:
              Navigator.pushReplacementNamed(context, '/notifications');
              break;
            case 3:
              // Already on profile
              break;
          }
        },
      ),
    );
  }

  Widget _buildInfoCard(String title, String value, Color color) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.cardWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.borderSubtle,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowColor,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 0.5.h),
          Text(
            title,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileOption(Map<String, dynamic> option) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: AppTheme.cardWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.borderSubtle,
          width: 1,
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
            color: option['color'].withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            _getIconData(option['icon']),
            color: option['color'],
            size: 6.w,
          ),
        ),
        title: Text(
          option['title'],
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: AppTheme.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          option['subtitle'],
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppTheme.textSecondary,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          color: AppTheme.textSecondary,
          size: 4.w,
        ),
        onTap: () {
          // Navigate to option route
          Navigator.pushNamed(context, option['route']);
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
      case 'account_balance':
        return Icons.account_balance;
      case 'local_hospital':
        return Icons.local_hospital;
      case 'settings':
        return Icons.settings;
      case 'help':
        return Icons.help;
      default:
        return Icons.info;
    }
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Logout',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppTheme.primaryNavy,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'Are you sure you want to logout?',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppTheme.textPrimary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: AppTheme.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Handle logout
              Navigator.pushReplacementNamed(context, '/login');
            },
            child: Text(
              'Logout',
              style: TextStyle(color: AppTheme.emergencyRed),
            ),
          ),
        ],
      ),
    );
  }
}
