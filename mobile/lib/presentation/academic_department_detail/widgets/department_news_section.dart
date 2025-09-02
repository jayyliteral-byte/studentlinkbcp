import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class DepartmentNewsSection extends StatelessWidget {
  final List<Map<String, dynamic>> newsItems;

  const DepartmentNewsSection({
    super.key,
    required this.newsItems,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Department News',
                style: theme.textTheme.titleLarge?.copyWith(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, '/announcements'),
                child: Text(
                  'View All',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: AppTheme.interactiveBlue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: newsItems.length,
            separatorBuilder: (context, index) => SizedBox(height: 1.5.h),
            itemBuilder: (context, index) {
              final news = newsItems[index];
              return _buildNewsCard(context, news, theme);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNewsCard(
      BuildContext context, Map<String, dynamic> news, ThemeData theme) {
    final DateTime timestamp = news['timestamp'] as DateTime;
    final String timeAgo = _getTimeAgo(timestamp);

    return Container(
      padding: EdgeInsets.all(4.w),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // News Header
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                decoration: BoxDecoration(
                  color: _getCategoryColor(news['category'] as String)
                      .withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  news['category'] as String,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: _getCategoryColor(news['category'] as String),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                timeAgo,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.textSecondary,
                ),
              ),
            ],
          ),

          SizedBox(height: 2.h),

          // News Title
          Text(
            news['title'] as String,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),

          SizedBox(height: 1.h),

          // News Summary
          Text(
            news['summary'] as String,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondary,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),

          SizedBox(height: 2.h),

          // News Footer
          Row(
            children: [
              CustomIconWidget(
                iconName: 'person',
                color: AppTheme.textSecondary,
                size: 4.w,
              ),
              SizedBox(width: 1.w),
              Text(
                news['author'] as String,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.textSecondary,
                ),
              ),
              const Spacer(),
              InkWell(
                onTap: () => _shareNews(news),
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: EdgeInsets.all(1.w),
                  child: CustomIconWidget(
                    iconName: 'share',
                    color: AppTheme.textSecondary,
                    size: 4.w,
                  ),
                ),
              ),
              SizedBox(width: 2.w),
              InkWell(
                onTap: () => _bookmarkNews(news),
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: EdgeInsets.all(1.w),
                  child: CustomIconWidget(
                    iconName: news['isBookmarked'] == true
                        ? 'bookmark'
                        : 'bookmark_border',
                    color: news['isBookmarked'] == true
                        ? AppTheme.warningAmber
                        : AppTheme.textSecondary,
                    size: 4.w,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'academic':
        return AppTheme.primaryNavy;
      case 'event':
        return AppTheme.successGreen;
      case 'announcement':
        return AppTheme.interactiveBlue;
      case 'deadline':
        return AppTheme.emergencyRed;
      default:
        return AppTheme.textSecondary;
    }
  }

  String _getTimeAgo(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }

  void _shareNews(Map<String, dynamic> news) {
    // Share functionality would be implemented here
  }

  void _bookmarkNews(Map<String, dynamic> news) {
    // Bookmark functionality would be implemented here
  }
}
