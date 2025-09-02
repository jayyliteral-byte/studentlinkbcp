import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class StatusTimelineWidget extends StatelessWidget {
  final List<Map<String, dynamic>> statusHistory;

  const StatusTimelineWidget({
    super.key,
    required this.statusHistory,
  });

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'submitted':
        return AppTheme.textSecondary;
      case 'assigned':
        return AppTheme.warningAmber;
      case 'in progress':
        return AppTheme.interactiveBlue;
      case 'resolved':
        return AppTheme.successGreen;
      case 'closed':
        return AppTheme.textSecondary;
      default:
        return AppTheme.textSecondary;
    }
  }

  String _getStatusIcon(String status) {
    switch (status.toLowerCase()) {
      case 'submitted':
        return 'send';
      case 'assigned':
        return 'assignment_ind';
      case 'in progress':
        return 'build';
      case 'resolved':
        return 'check_circle';
      case 'closed':
        return 'close';
      default:
        return 'radio_button_unchecked';
    }
  }

  @override
  Widget build(BuildContext context) {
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
                'Status Progress',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 2.h),
              ...statusHistory.asMap().entries.map((entry) {
                final index = entry.key;
                final status = entry.value;
                final isLast = index == statusHistory.length - 1;
                final statusColor = _getStatusColor(status['status']);

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Timeline indicator
                    Column(
                      children: [
                        Container(
                          width: 8.w,
                          height: 8.w,
                          decoration: BoxDecoration(
                            color: statusColor.withValues(alpha: 0.2),
                            shape: BoxShape.circle,
                            border: Border.all(color: statusColor, width: 2),
                          ),
                          child: Center(
                            child: CustomIconWidget(
                              iconName: _getStatusIcon(status['status']),
                              color: statusColor,
                              size: 16,
                            ),
                          ),
                        ),
                        if (!isLast)
                          Container(
                            width: 2,
                            height: 6.h,
                            color: colorScheme.outline.withValues(alpha: 0.3),
                          ),
                      ],
                    ),
                    SizedBox(width: 3.w),
                    // Status content
                    Expanded(
                      child: Container(
                        margin: EdgeInsets.only(bottom: isLast ? 0 : 2.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  status['status'] ?? '',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: statusColor,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  status['date'] ?? '',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 0.5.h),
                            Text(
                              status['message'] ?? '',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                            if (status['staff'] != null) ...[
                              SizedBox(height: 0.5.h),
                              Text(
                                'By: ${status['staff']}',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colorScheme.primary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
