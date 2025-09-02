import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ConcernInfoWidget extends StatelessWidget {
  final Map<String, dynamic> concernData;

  const ConcernInfoWidget({
    super.key,
    required this.concernData,
  });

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

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      child: Card(
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                concernData['title'] ?? '',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),

              SizedBox(height: 2.h),

              // Status and Priority Row
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 3.w,
                      vertical: 1.h,
                    ),
                    decoration: BoxDecoration(
                      color: _getStatusColor(concernData['status'], colorScheme)
                          .withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color:
                            _getStatusColor(concernData['status'], colorScheme),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      concernData['status'] ?? '',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color:
                            _getStatusColor(concernData['status'], colorScheme),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: _getPriorityColor(
                          concernData['priority'], colorScheme),
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 1.w),
                  Text(
                    '${concernData['priority']} Priority',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 2.h),

              // Department and Category
              _buildInfoRow(
                context,
                'Department',
                concernData['department'] ?? '',
                Icons.business,
              ),

              _buildInfoRow(
                context,
                'Category',
                concernData['category'] ?? '',
                Icons.category,
              ),

              _buildInfoRow(
                context,
                'Assigned To',
                concernData['assignedTo'] ?? 'Not assigned',
                Icons.person_outline,
              ),

              SizedBox(height: 2.h),

              // Description
              Text(
                'Description:',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 1.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(3.w),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color: colorScheme.outline.withValues(alpha: 0.3)),
                ),
                child: Text(
                  concernData['description'] ?? '',
                  style: theme.textTheme.bodyMedium,
                ),
              ),

              // Attachments
              if (concernData['attachments'] != null &&
                  (concernData['attachments'] as List).isNotEmpty) ...[
                SizedBox(height: 2.h),
                Text(
                  'Attachments:',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 1.h),
                ...((concernData['attachments'] as List)
                    .map((attachment) => _buildAttachmentItem(
                          context,
                          attachment,
                        ))),
              ],

              SizedBox(height: 2.h),

              // Dates
              Container(
                padding: EdgeInsets.all(3.w),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    _buildInfoRow(
                      context,
                      'Submitted',
                      concernData['submissionDate'] ?? '',
                      Icons.schedule,
                      isCompact: true,
                    ),
                    SizedBox(height: 0.5.h),
                    _buildInfoRow(
                      context,
                      'Last Update',
                      concernData['lastUpdate'] ?? '',
                      Icons.update,
                      isCompact: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    String label,
    String value,
    IconData icon, {
    bool isCompact = false,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: EdgeInsets.only(bottom: isCompact ? 0 : 1.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 18,
            color: colorScheme.onSurfaceVariant,
          ),
          SizedBox(width: 2.w),
          Text(
            '$label: ',
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttachmentItem(
    BuildContext context,
    Map<String, dynamic> attachment,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: EdgeInsets.only(bottom: 1.h),
      padding: EdgeInsets.all(2.w),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colorScheme.outline.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 12.w,
            height: 12.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: colorScheme.outline),
            ),
            child: attachment['type'] == 'image'
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(5),
                    child: CustomImageWidget(
                      imageUrl: attachment['url'] ?? '',
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  )
                : Center(
                    child: CustomIconWidget(
                      iconName: 'description',
                      color: colorScheme.primary,
                      size: 24,
                    ),
                  ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  attachment['name'] ?? '',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  attachment['type']?.toUpperCase() ?? '',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              // Open attachment
            },
            icon: CustomIconWidget(
              iconName: 'open_in_new',
              color: colorScheme.primary,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}