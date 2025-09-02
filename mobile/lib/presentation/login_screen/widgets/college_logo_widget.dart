import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class CollegeLogoWidget extends StatelessWidget {
  const CollegeLogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // College Logo Container
        Container(
          width: 25.w,
          height: 25.w,
          decoration: BoxDecoration(
            color: AppTheme.cardWhite,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppTheme.shadowLight,
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Center(
            child: Container(
              width: 20.w,
              height: 20.w,
              decoration: const BoxDecoration(
                color: AppTheme.primaryNavy,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  'BCP',
                  style: TextStyle(
                    color: AppTheme.cardWhite,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),
          ),
        ),

        SizedBox(height: 3.h),

        // College Name
        Text(
          'Bestlink College',
          style: TextStyle(
            color: AppTheme.primaryNavy,
            fontSize: 18.sp,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
          textAlign: TextAlign.center,
        ),

        SizedBox(height: 0.5.h),

        // Subtitle
        Text(
          'of the Philippines',
          style: TextStyle(
            color: AppTheme.textSecondary,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.3,
          ),
          textAlign: TextAlign.center,
        ),

        SizedBox(height: 1.h),

        // StudentLink App Title
        Text(
          'StudentLink Mobile',
          style: TextStyle(
            color: AppTheme.interactiveBlue,
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.4,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
