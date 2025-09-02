import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class PrioritySelectorWidget extends StatelessWidget {
  final String selectedPriority;
  final Function(String) onChanged;

  const PrioritySelectorWidget({
    super.key,
    required this.selectedPriority,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final List<Map<String, dynamic>> priorities = [
      {
        'label': 'Low',
        'value': 'Low',
        'color': AppTheme.successGreen,
        'description': 'Non-urgent, can wait several days',
      },
      {
        'label': 'Medium',
        'value': 'Medium',
        'color': AppTheme.warningAmber,
        'description': 'Important, needs attention within 2-3 days',
      },
      {
        'label': 'High',
        'value': 'High',
        'color': Colors.orange,
        'description': 'Urgent, requires attention within 24 hours',
      },
      {
        'label': 'Urgent',
        'value': 'Urgent',
        'color': AppTheme.emergencyRed,
        'description': 'Critical, needs immediate attention',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Priority Level *',
          style: theme.textTheme.labelLarge?.copyWith(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 1.h),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: colorScheme.outline),
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Column(
            children: priorities.asMap().entries.map((entry) {
              final index = entry.key;
              final priority = entry.value;
              final isSelected = selectedPriority == priority['value'];
              final isLast = index == priorities.length - 1;

              return InkWell(
                onTap: () => onChanged(priority['value']),
                borderRadius: BorderRadius.vertical(
                  top: index == 0 ? Radius.circular(8.0) : Radius.zero,
                  bottom: isLast ? Radius.circular(8.0) : Radius.zero,
                ),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? priority['color'].withValues(alpha: 0.1)
                        : Colors.transparent,
                    border: !isLast
                        ? Border(
                            bottom: BorderSide(
                                color:
                                    colorScheme.outline.withValues(alpha: 0.3)))
                        : null,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 5.w,
                        height: 5.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected
                                ? priority['color']
                                : colorScheme.outline,
                            width: 2,
                          ),
                          color: isSelected
                              ? priority['color']
                              : Colors.transparent,
                        ),
                        child: isSelected
                            ? Center(
                                child: CustomIconWidget(
                                  iconName: 'check',
                                  color: Colors.white,
                                  size: 12,
                                ),
                              )
                            : null,
                      ),
                      SizedBox(width: 3.w),
                      Container(
                        width: 3.w,
                        height: 3.w,
                        decoration: BoxDecoration(
                          color: priority['color'],
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 3.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              priority['label'],
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                                color: isSelected
                                    ? priority['color']
                                    : colorScheme.onSurface,
                              ),
                            ),
                            SizedBox(height: 0.5.h),
                            Text(
                              priority['description'],
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
