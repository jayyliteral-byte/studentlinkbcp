import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class FacilitiesDropdownWidget extends StatelessWidget {
  final String? selectedFacility;
  final Function(String?) onChanged;
  final String? errorText;

  const FacilitiesDropdownWidget({
    super.key,
    this.selectedFacility,
    required this.onChanged,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final List<String> facilities = [
      'Main Building - Room 101 (Admin Office)',
      'Main Building - Room 102 (Registrar)',
      'Main Building - Room 103 (Cashier)',
      'Main Building - Room 201 (Faculty Room)',
      'Main Building - Room 202 (Conference Room)',
      'Academic Building A - Room A101 (IT Laboratory)',
      'Academic Building A - Room A102 (Computer Lab 1)',
      'Academic Building A - Room A103 (Computer Lab 2)',
      'Academic Building A - Room A201 (Lecture Hall 1)',
      'Academic Building A - Room A202 (Lecture Hall 2)',
      'Academic Building B - Room B101 (Business Lab)',
      'Academic Building B - Room B102 (Accounting Lab)',
      'Academic Building B - Room B201 (Psychology Lab)',
      'Academic Building B - Room B202 (Criminology Lab)',
      'Library Building - Ground Floor (Main Library)',
      'Library Building - Second Floor (Study Area)',
      'Library Building - Third Floor (Research Section)',
      'Student Center - Ground Floor (Cafeteria)',
      'Student Center - Second Floor (Student Lounge)',
      'Student Center - Guidance Office',
      'Student Center - Health Services',
      'Gymnasium - Main Court',
      'Gymnasium - Equipment Room',
      'Campus Grounds - Parking Area A',
      'Campus Grounds - Parking Area B',
      'Campus Grounds - Garden Area',
      'Campus Grounds - Entrance Gate',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Facility/Location',
          style: theme.textTheme.labelLarge?.copyWith(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 1.h),
        DropdownButtonFormField<String>(
          initialValue: selectedFacility,
          onChanged: onChanged,
          decoration: InputDecoration(
            hintText: 'Select facility or location (optional)',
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
            contentPadding:
                EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.5.h),
            suffixIcon: CustomIconWidget(
              iconName: 'keyboard_arrow_down',
              color: colorScheme.onSurfaceVariant,
              size: 24,
            ),
            errorText: errorText,
          ),
          items: facilities.map((String facility) {
            return DropdownMenuItem<String>(
              value: facility,
              child: Text(
                facility,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurface,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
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
