import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class DepartmentDropdownWidget extends StatelessWidget {
  final String? selectedDepartment;
  final Function(String?) onChanged;
  final String? errorText;

  const DepartmentDropdownWidget({
    super.key,
    this.selectedDepartment,
    required this.onChanged,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final List<String> departments = [
      'Accounting Information System',
      'Business Administration',
      'Bookstore and Uniform',
      'Campus Ministry',
      'Career and Placement',
      'Cashier',
      'Computer Engineering',
      'Criminology',
      'Elementary Education',
      'Entrepreneurship',
      'Faculty Concerns',
      'Guidance and Counseling',
      'Health Services',
      'Hospitality Management',
      'Information Technology',
      'MIS',
      'Office Administration',
      'Prefect of Discipline',
      'Psychology',
      'Registrar',
      'Scholarship and Financial Assistance',
      'Secondary Education',
      'Student Affairs',
      'Tourism Management',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Department/Service *',
          style: theme.textTheme.labelLarge?.copyWith(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 1.h),
        DropdownButtonFormField<String>(
          initialValue: selectedDepartment,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: 'Select department or service',
            hintStyle: theme.inputDecorationTheme.hintStyle,
            filled: true,
            fillColor: colorScheme.surface,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(
                color:
                    errorText != null ? colorScheme.error : colorScheme.outline,
                width: 1.0,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(
                color:
                    errorText != null ? colorScheme.error : colorScheme.outline,
                width: 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(
                color: errorText != null
                    ? colorScheme.error
                    : colorScheme.secondary,
                width: 2.0,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(
                color: colorScheme.error,
                width: 1.0,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(
                color: colorScheme.error,
                width: 2.0,
              ),
            ),
            contentPadding:
                EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
            suffixIcon: CustomIconWidget(
              iconName: 'keyboard_arrow_down',
              color: colorScheme.onSurfaceVariant,
              size: 24,
            ),
            errorText: errorText,
          ),
          items: departments.map((String department) {
            return DropdownMenuItem<String>(
              value: department,
              child: Text(
                department,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            );
          }).toList(),
        ),
        if (errorText != null) ...[
          SizedBox(height: 0.5.h),
          Text(
            errorText!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.error,
            ),
          ),
        ],
      ],
    );
  }
}
