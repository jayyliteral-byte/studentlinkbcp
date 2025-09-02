import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class CommunicationThreadWidget extends StatelessWidget {
  final List<Map<String, dynamic>> communications;
  final VoidCallback onAddFollowUp;

  const CommunicationThreadWidget({
    super.key,
    required this.communications,
    required this.onAddFollowUp,
  });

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
              Row(
                children: [
                  Text(
                    'Communication Thread',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: onAddFollowUp,
                    icon: CustomIconWidget(
                      iconName: 'add',
                      color: colorScheme.primary,
                      size: 16,
                    ),
                    label: Text(
                      'Follow-up',
                      style: TextStyle(color: colorScheme.primary),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 2.h),
              if (communications.isEmpty)
                Center(
                  child: Padding(
                    padding: EdgeInsets.all(4.w),
                    child: Text(
                      'No communications yet',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                )
              else
                ...communications.map((comm) => _buildMessageBubble(
                      context,
                      comm,
                    )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMessageBubble(
    BuildContext context,
    Map<String, dynamic> communication,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isStudent = communication['sender'] == 'student';

    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      child: Row(
        mainAxisAlignment:
            isStudent ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isStudent) ...[
            CircleAvatar(
              backgroundColor: colorScheme.primary.withValues(alpha: 0.1),
              child: CustomIconWidget(
                iconName: 'support_agent',
                color: colorScheme.primary,
                size: 20,
              ),
            ),
            SizedBox(width: 2.w),
          ],
          Flexible(
            flex: 3,
            child: Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: isStudent ? AppTheme.borderSubtle : colorScheme.surface,
                borderRadius: BorderRadius.circular(12).copyWith(
                  topRight: isStudent ? Radius.zero : null,
                  topLeft: !isStudent ? Radius.zero : null,
                ),
                border: Border.all(
                  color: colorScheme.outline.withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isStudent) ...[
                    Text(
                      '${communication['staffName']} - ${communication['staffRole']}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colorScheme.primary,
                      ),
                    ),
                    SizedBox(height: 0.5.h),
                  ],
                  Text(
                    communication['message'] ?? '',
                    style: theme.textTheme.bodyMedium,
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    communication['timestamp'] ?? '',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (isStudent) ...[
            SizedBox(width: 2.w),
            CircleAvatar(
              backgroundColor: colorScheme.primaryContainer,
              child: CustomIconWidget(
                iconName: 'person',
                color: colorScheme.primary,
                size: 20,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
