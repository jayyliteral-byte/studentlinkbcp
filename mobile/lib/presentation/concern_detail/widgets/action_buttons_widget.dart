import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ActionButtonsWidget extends StatelessWidget {
  final Map<String, dynamic> concernData;
  final VoidCallback onContactDepartment;
  final VoidCallback onRateResolution;

  const ActionButtonsWidget({
    super.key,
    required this.concernData,
    required this.onContactDepartment,
    required this.onRateResolution,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isResolved = concernData['status']?.toLowerCase() == 'resolved' ||
        concernData['status']?.toLowerCase() == 'closed';

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Actions',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 2.h),

              // Contact Department Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: onContactDepartment,
                  icon: CustomIconWidget(
                    iconName: 'contact_support',
                    color: colorScheme.onPrimary,
                    size: 20,
                  ),
                  label: Text('Contact ${concernData['department']}'),
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 1.5.h),
                    backgroundColor: colorScheme.primary,
                    foregroundColor: colorScheme.onPrimary,
                  ),
                ),
              ),

              SizedBox(height: 1.h),

              // Rate Resolution Button (only show if resolved)
              if (isResolved) ...[
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: onRateResolution,
                    icon: CustomIconWidget(
                      iconName: 'star',
                      color: AppTheme.warningAmber,
                      size: 20,
                    ),
                    label: Text(
                      'Rate Resolution',
                      style: TextStyle(color: colorScheme.onSurface),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 1.5.h),
                      side: BorderSide(color: AppTheme.warningAmber),
                    ),
                  ),
                ),
                SizedBox(height: 1.h),
              ],

              // Additional Action Buttons Row
              Row(
                children: [
                  Expanded(
                    child: TextButton.icon(
                      onPressed: () {
                        // Share concern functionality
                      },
                      icon: CustomIconWidget(
                        iconName: 'share',
                        color: colorScheme.onSurfaceVariant,
                        size: 16,
                      ),
                      label: Text(
                        'Share',
                        style: TextStyle(color: colorScheme.onSurfaceVariant),
                      ),
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 3.h,
                    color: colorScheme.outline.withValues(alpha: 0.3),
                  ),
                  Expanded(
                    child: TextButton.icon(
                      onPressed: () {
                        // Download/Print concern details
                      },
                      icon: CustomIconWidget(
                        iconName: 'download',
                        color: colorScheme.onSurfaceVariant,
                        size: 16,
                      ),
                      label: Text(
                        'Download',
                        style: TextStyle(color: colorScheme.onSurfaceVariant),
                      ),
                    ),
                  ),
                ],
              ),

              // Emergency Contact (if urgent priority)
              if (concernData['priority']?.toLowerCase() == 'urgent' ||
                  concernData['priority']?.toLowerCase() == 'high') ...[
                SizedBox(height: 2.h),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(3.w),
                  decoration: BoxDecoration(
                    color: AppTheme.emergencyRed.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppTheme.emergencyRed.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CustomIconWidget(
                            iconName: 'priority_high',
                            color: AppTheme.emergencyRed,
                            size: 20,
                          ),
                          SizedBox(width: 2.w),
                          Text(
                            'High Priority Concern',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppTheme.emergencyRed,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 1.h),
                      Text(
                        'For urgent matters, contact emergency line: +63 123 456 7890',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: AppTheme.emergencyRed,
                        ),
                      ),
                      SizedBox(height: 1.h),
                      TextButton.icon(
                        onPressed: () {
                          // Call emergency line
                        },
                        icon: CustomIconWidget(
                          iconName: 'call',
                          color: AppTheme.emergencyRed,
                          size: 16,
                        ),
                        label: Text(
                          'Call Emergency Line',
                          style: TextStyle(color: AppTheme.emergencyRed),
                        ),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
