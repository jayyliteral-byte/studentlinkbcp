import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import '../core/app_export.dart';

class SearchHeaderWidget extends StatefulWidget {
  final String? hintText;
  final Function(String)? onSearch;
  final Function()? onNotificationTap;
  final int notificationCount;
  final String userName;

  const SearchHeaderWidget({
    super.key,
    this.hintText,
    this.onSearch,
    this.onNotificationTap,
    this.notificationCount = 0,
    this.userName = 'Juan Dela Cruz',
  });

  @override
  State<SearchHeaderWidget> createState() => _SearchHeaderWidgetState();
}

class _SearchHeaderWidgetState extends State<SearchHeaderWidget> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearchFocused = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      color: AppTheme.cardWhite,
      padding: EdgeInsets.fromLTRB(4.w, 2.h, 4.w, 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row with greeting and notification
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Greeting
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome back,',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(height: 0.5.h),
                  Text(
                    widget.userName,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: AppTheme.primaryNavy,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
              
              // Notification bell
              GestureDetector(
                onTap: widget.onNotificationTap,
                child: Container(
                  width: 12.w,
                  height: 12.w,
                  decoration: BoxDecoration(
                    color: AppTheme.backgroundLight,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.borderSubtle,
                      width: 1,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: CustomIconWidget(
                          iconName: 'notifications',
                          color: AppTheme.primaryNavy,
                          size: 6.w,
                        ),
                      ),
                      if (widget.notificationCount > 0)
                        Positioned(
                          right: 2,
                          top: 2,
                          child: Container(
                            width: 5.w,
                            height: 5.w,
                            decoration: BoxDecoration(
                              color: AppTheme.emergencyRed,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Text(
                                widget.notificationCount.toString(),
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: AppTheme.cardWhite,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          
          SizedBox(height: 3.h),
          
          // Search bar
          Container(
            decoration: BoxDecoration(
              color: AppTheme.backgroundLight,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _isSearchFocused 
                    ? AppTheme.interactiveBlue 
                    : AppTheme.borderSubtle,
                width: _isSearchFocused ? 2 : 1,
              ),
            ),
            child: TextField(
              controller: _searchController,
              onChanged: widget.onSearch,
              onTap: () {
                setState(() {
                  _isSearchFocused = true;
                });
              },
              onSubmitted: (value) {
                setState(() {
                  _isSearchFocused = false;
                });
                widget.onSearch?.call(value);
              },
              decoration: InputDecoration(
                hintText: widget.hintText ?? 'Search departments and services...',
                hintStyle: theme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textSecondary,
                  fontSize: 14,
                ),
                prefixIcon: Padding(
                  padding: EdgeInsets.all(4.w),
                  child: CustomIconWidget(
                    iconName: 'search',
                    color: AppTheme.textSecondary,
                    size: 5.w,
                  ),
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 4.w,
                  vertical: 3.h,
                ),
              ),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textPrimary,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
