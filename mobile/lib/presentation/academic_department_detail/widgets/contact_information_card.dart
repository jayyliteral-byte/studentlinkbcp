import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ContactInformationCard extends StatelessWidget {
  final Map<String, dynamic> contactInfo;

  const ContactInformationCard({
    super.key,
    required this.contactInfo,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.cardWhite,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowLight,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: 'contact_phone',
                color: AppTheme.primaryNavy,
                size: 6.w,
              ),
              SizedBox(width: 3.w),
              Text(
                'Contact Information',
                style: theme.textTheme.titleLarge?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),

          // Office Location
          _buildContactItem(
            context,
            icon: 'location_on',
            title: 'Office Location',
            content: contactInfo['location'] as String,
            onTap: () => _showDirections(context),
          ),

          SizedBox(height: 2.h),

          // Phone Numbers
          _buildContactItem(
            context,
            icon: 'phone',
            title: 'Phone',
            content: contactInfo['phone'] as String,
            onTap: () => _makePhoneCall(contactInfo['phone'] as String),
          ),

          SizedBox(height: 2.h),

          // Email
          _buildContactItem(
            context,
            icon: 'email',
            title: 'Email',
            content: contactInfo['email'] as String,
            onTap: () => _sendEmail(contactInfo['email'] as String),
          ),

          SizedBox(height: 2.h),

          // Office Hours
          _buildContactItem(
            context,
            icon: 'schedule',
            title: 'Office Hours',
            content: contactInfo['hours'] as String,
            onTap: null,
          ),

          SizedBox(height: 3.h),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () =>
                      _makePhoneCall(contactInfo['phone'] as String),
                  icon: CustomIconWidget(
                    iconName: 'phone',
                    color: AppTheme.cardWhite,
                    size: 4.w,
                  ),
                  label: Text(
                    'Call',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: AppTheme.cardWhite,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.successGreen,
                    padding: EdgeInsets.symmetric(vertical: 1.5.h),
                  ),
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _sendEmail(contactInfo['email'] as String),
                  icon: CustomIconWidget(
                    iconName: 'email',
                    color: AppTheme.primaryNavy,
                    size: 4.w,
                  ),
                  label: Text(
                    'Email',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: AppTheme.primaryNavy,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 1.5.h),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem(
    BuildContext context, {
    required String icon,
    required String title,
    required String content,
    VoidCallback? onTap,
  }) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 1.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: AppTheme.interactiveBlue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: CustomIconWidget(
                iconName: icon,
                color: AppTheme.interactiveBlue,
                size: 4.w,
              ),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: AppTheme.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 0.5.h),
                  Text(
                    content,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: onTap != null
                          ? AppTheme.interactiveBlue
                          : AppTheme.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              CustomIconWidget(
                iconName: 'arrow_forward_ios',
                color: AppTheme.textSecondary,
                size: 4.w,
              ),
          ],
        ),
      ),
    );
  }

  void _makePhoneCall(String phoneNumber) {
    Fluttertoast.showToast(
      msg: "Calling $phoneNumber...",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.successGreen,
      textColor: AppTheme.cardWhite,
    );
  }

  void _sendEmail(String email) {
    Fluttertoast.showToast(
      msg: "Opening email to $email...",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.interactiveBlue,
      textColor: AppTheme.cardWhite,
    );
  }

  void _showDirections(BuildContext context) {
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
              'Get Directions',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            SizedBox(height: 2.h),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'map',
                color: AppTheme.interactiveBlue,
                size: 6.w,
              ),
              title: const Text('Open in Maps'),
              onTap: () {
                Navigator.pop(context);
                Fluttertoast.showToast(
                  msg: "Opening directions in Maps...",
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.BOTTOM,
                );
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'directions_walk',
                color: AppTheme.successGreen,
                size: 6.w,
              ),
              title: const Text('Walking Directions'),
              onTap: () {
                Navigator.pop(context);
                Fluttertoast.showToast(
                  msg: "Getting walking directions...",
                  toastLength: Toast.LENGTH_SHORT,
                  gravity: ToastGravity.BOTTOM,
                );
              },
            ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }
}
