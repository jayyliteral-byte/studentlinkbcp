import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ConcernCardWidget extends StatefulWidget {
  final Map<String, dynamic> concern;
  final VoidCallback onTap;

  const ConcernCardWidget({
    super.key,
    required this.concern,
    required this.onTap,
  });

  @override
  State<ConcernCardWidget> createState() => _ConcernCardWidgetState();
}

class _ConcernCardWidgetState extends State<ConcernCardWidget> {
  bool _isExpanded = false;

  Color _getStatusColor(String status, ColorScheme colorScheme) {
    switch (status.toLowerCase()) {
      case 'pending':
        return AppTheme.warningAmber;
      case 'in progress':
        return AppTheme.interactiveBlue;
      case 'resolved':
        return AppTheme.successGreen;
      case 'closed':
        return colorScheme.outline;
      default:
        return colorScheme.outline;
    }
  }

  Color _getPriorityColor(String priority, ColorScheme colorScheme) {
    switch (priority.toLowerCase()) {
      case 'urgent':
      case 'high':
        return AppTheme.emergencyRed;
      case 'medium':
        return AppTheme.warningAmber;
      case 'low':
        return AppTheme.successGreen;
      default:
        return colorScheme.outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final concern = widget.concern;

    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(12.0),
          child: Padding(
            padding: EdgeInsets.all(4.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Row
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        concern['title'] ?? '',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: colorScheme.onSurface,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() => _isExpanded = !_isExpanded);
                      },
                      icon: CustomIconWidget(
                        iconName: _isExpanded ? 'expand_less' : 'expand_more',
                        color: colorScheme.onSurfaceVariant,
                        size: 24,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 1.h),

                // Status and Department Row
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 2.w,
                        vertical: 0.5.h,
                      ),
                      decoration: BoxDecoration(
                        color: _getStatusColor(concern['status'], colorScheme)
                            .withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color:
                              _getStatusColor(concern['status'], colorScheme),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        concern['status'] ?? '',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color:
                              _getStatusColor(concern['status'], colorScheme),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color:
                            _getPriorityColor(concern['priority'], colorScheme),
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 1.w),
                    Text(
                      '${concern['priority']} Priority',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      concern['department'] ?? '',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 1.h),

                // Submission Date
                Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'schedule',
                      color: colorScheme.onSurfaceVariant,
                      size: 16,
                    ),
                    SizedBox(width: 1.w),
                    Text(
                      'Submitted: ${concern['submissionDate']}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),

                // Expandable Content
                if (_isExpanded) ...[
                  SizedBox(height: 2.h),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(3.w),
                    decoration: BoxDecoration(
                      color: colorScheme.surface,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Description:',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 1.h),
                        Text(
                          concern['description'] ?? '',
                          style: theme.textTheme.bodyMedium,
                        ),
                        SizedBox(height: 2.h),
                        Row(
                          children: [
                            CustomIconWidget(
                              iconName: 'update',
                              color: colorScheme.onSurfaceVariant,
                              size: 16,
                            ),
                            SizedBox(width: 1.w),
                            Text(
                              'Last update: ${concern['lastUpdate']}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
