import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class RegistrationLinkWidget extends StatelessWidget {
  const RegistrationLinkWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'New student? ',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
          GestureDetector(
            onTap: () {
              // Handle registration navigation
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                      'Please visit the registrar office for new student registration'),
                  duration: Duration(seconds: 3),
                ),
              );
            },
            child: Text(
              'Register',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.interactiveBlue,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
                decorationColor: AppTheme.interactiveBlue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
