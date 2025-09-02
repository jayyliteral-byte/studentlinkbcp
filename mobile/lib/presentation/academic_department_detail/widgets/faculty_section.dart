import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class FacultySection extends StatelessWidget {
  final List<Map<String, dynamic>> facultyMembers;

  const FacultySection({
    super.key,
    required this.facultyMembers,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Faculty Members',
            style: theme.textTheme.titleLarge?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 3.w,
              mainAxisSpacing: 2.h,
              childAspectRatio: 0.8,
            ),
            itemCount: facultyMembers.length,
            itemBuilder: (context, index) {
              final faculty = facultyMembers[index];
              return _buildFacultyCard(context, faculty, theme);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFacultyCard(
      BuildContext context, Map<String, dynamic> faculty, ThemeData theme) {
    return GestureDetector(
      onTap: () => _showFacultyDetails(context, faculty),
      onLongPress: () => _showFacultyContextMenu(context, faculty),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.cardWhite,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppTheme.shadowLight,
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Faculty Photo
            Container(
              margin: EdgeInsets.all(3.w),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(50),
                child: CustomImageWidget(
                  imageUrl: faculty['photo'] as String,
                  width: 20.w,
                  height: 20.w,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Faculty Name
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 2.w),
              child: Text(
                faculty['name'] as String,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            SizedBox(height: 1.h),

            // Faculty Title
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 2.w),
              child: Text(
                faculty['title'] as String,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.textSecondary,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            SizedBox(height: 1.h),

            // Specialization Tags
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 2.w),
                child: Wrap(
                  spacing: 1.w,
                  runSpacing: 0.5.h,
                  alignment: WrapAlignment.center,
                  children: (faculty['specializations'] as List<String>)
                      .take(2)
                      .map((spec) => Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 2.w, vertical: 0.5.h),
                            decoration: BoxDecoration(
                              color: AppTheme.interactiveBlue
                                  .withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              spec,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: AppTheme.interactiveBlue,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ))
                      .toList(),
                ),
              ),
            ),

            SizedBox(height: 1.h),
          ],
        ),
      ),
    );
  }

  void _showFacultyDetails(BuildContext context, Map<String, dynamic> faculty) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        maxChildSize: 0.9,
        minChildSize: 0.5,
        builder: (context, scrollController) => Container(
          padding: EdgeInsets.all(4.w),
          child: Column(
            children: [
              Container(
                width: 10.w,
                height: 0.5.h,
                decoration: BoxDecoration(
                  color: AppTheme.borderSubtle,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(height: 2.h),
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    children: [
                      // Faculty Photo
                      ClipRRect(
                        borderRadius: BorderRadius.circular(60),
                        child: CustomImageWidget(
                          imageUrl: faculty['photo'] as String,
                          width: 30.w,
                          height: 30.w,
                          fit: BoxFit.cover,
                        ),
                      ),

                      SizedBox(height: 2.h),

                      // Faculty Name
                      Text(
                        faculty['name'] as String,
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                        textAlign: TextAlign.center,
                      ),

                      SizedBox(height: 1.h),

                      // Faculty Title
                      Text(
                        faculty['title'] as String,
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: AppTheme.textSecondary,
                                ),
                        textAlign: TextAlign.center,
                      ),

                      SizedBox(height: 3.h),

                      // Bio
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(4.w),
                        decoration: BoxDecoration(
                          color: AppTheme.backgroundLight,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Biography',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                            SizedBox(height: 1.h),
                            Text(
                              faculty['bio'] as String,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 2.h),

                      // Specializations
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(4.w),
                        decoration: BoxDecoration(
                          color: AppTheme.backgroundLight,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Specializations',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                            SizedBox(height: 1.h),
                            Wrap(
                              spacing: 2.w,
                              runSpacing: 1.h,
                              children: (faculty['specializations']
                                      as List<String>)
                                  .map((spec) => Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 3.w, vertical: 1.h),
                                        decoration: BoxDecoration(
                                          color: AppTheme.interactiveBlue
                                              .withValues(alpha: 0.1),
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          border: Border.all(
                                            color: AppTheme.interactiveBlue
                                                .withValues(alpha: 0.3),
                                          ),
                                        ),
                                        child: Text(
                                          spec,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                color: AppTheme.interactiveBlue,
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      ))
                                  .toList(),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 3.h),

                      // Contact Actions
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () =>
                                  _contactFaculty(faculty['email'] as String),
                              icon: CustomIconWidget(
                                iconName: 'email',
                                color: AppTheme.cardWhite,
                                size: 4.w,
                              ),
                              label: const Text('Email'),
                            ),
                          ),
                          SizedBox(width: 3.w),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () => _viewFullProfile(faculty),
                              icon: CustomIconWidget(
                                iconName: 'person',
                                color: AppTheme.primaryNavy,
                                size: 4.w,
                              ),
                              label: const Text('Full Profile'),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 2.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showFacultyContextMenu(
      BuildContext context, Map<String, dynamic> faculty) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 10.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: AppTheme.borderSubtle,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              faculty['name'] as String,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            SizedBox(height: 2.h),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'person',
                color: AppTheme.interactiveBlue,
                size: 6.w,
              ),
              title: const Text('View Full Profile'),
              onTap: () {
                Navigator.pop(context);
                _viewFullProfile(faculty);
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'email',
                color: AppTheme.successGreen,
                size: 6.w,
              ),
              title: const Text('Send Email'),
              onTap: () {
                Navigator.pop(context);
                _contactFaculty(faculty['email'] as String);
              },
            ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }

  void _contactFaculty(String email) {
    Fluttertoast.showToast(
      msg: "Opening email to $email...",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.interactiveBlue,
      textColor: AppTheme.cardWhite,
    );
  }

  void _viewFullProfile(Map<String, dynamic> faculty) {
    Fluttertoast.showToast(
      msg: "Opening full profile for ${faculty['name']}...",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: AppTheme.primaryNavy,
      textColor: AppTheme.cardWhite,
    );
  }
}
