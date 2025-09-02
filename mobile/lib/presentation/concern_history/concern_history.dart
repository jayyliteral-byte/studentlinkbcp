import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import './widgets/concern_card_widget.dart';
import './widgets/empty_state_widget.dart';
import './widgets/filter_chips_widget.dart';
import './widgets/search_bar_widget.dart';

class ConcernHistory extends StatefulWidget {
  const ConcernHistory({super.key});

  @override
  State<ConcernHistory> createState() => _ConcernHistoryState();
}

class _ConcernHistoryState extends State<ConcernHistory> {
  String _searchQuery = '';
  String _selectedFilter = 'All';
  bool _isLoading = false;
  final List<Map<String, dynamic>> _concerns = [
    {
      'id': 'C001',
      'title': 'Library WiFi Connection Issues',
      'description':
          'Internet connectivity problems in the library study area affecting research work.',
      'department': 'IT Services',
      'status': 'In Progress',
      'priority': 'Medium',
      'submissionDate': '2025-01-15 10:30 AM',
      'lastUpdate': '2025-01-16 02:15 PM',
    },
    {
      'id': 'C002',
      'title': 'Cafeteria Food Quality Complaint',
      'description':
          'Poor quality of meals served during lunch hours affecting student health.',
      'department': 'Food Services',
      'status': 'Pending',
      'priority': 'High',
      'submissionDate': '2025-01-14 09:45 AM',
      'lastUpdate': '2025-01-14 09:45 AM',
    },
    {
      'id': 'C003',
      'title': 'Broken Air Conditioning in Room A101',
      'description':
          'AC unit not working properly in computer laboratory causing discomfort.',
      'department': 'Facilities Management',
      'status': 'Resolved',
      'priority': 'Low',
      'submissionDate': '2025-01-10 02:20 PM',
      'lastUpdate': '2025-01-12 11:30 AM',
    },
    {
      'id': 'C004',
      'title': 'Scholarship Application Delay',
      'description':
          'Delayed processing of scholarship applications for this semester.',
      'department': 'Financial Aid',
      'status': 'Closed',
      'priority': 'Medium',
      'submissionDate': '2025-01-05 01:15 PM',
      'lastUpdate': '2025-01-08 04:45 PM',
    },
  ];

  List<Map<String, dynamic>> get _filteredConcerns {
    List<Map<String, dynamic>> filtered = _concerns;

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((concern) {
        return concern['title']
                .toLowerCase()
                .contains(_searchQuery.toLowerCase()) ||
            concern['description']
                .toLowerCase()
                .contains(_searchQuery.toLowerCase()) ||
            concern['department']
                .toLowerCase()
                .contains(_searchQuery.toLowerCase());
      }).toList();
    }

    // Filter by status
    if (_selectedFilter != 'All') {
      filtered = filtered
          .where((concern) => concern['status'] == _selectedFilter)
          .toList();
    }

    return filtered;
  }

  Future<void> _refreshConcerns() async {
    setState(() => _isLoading = true);
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: CustomAppBar(
        title: 'My Concerns',
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: colorScheme.onPrimary,
            size: 24,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              // Filter modal implementation
            },
            icon: CustomIconWidget(
              iconName: 'filter_list',
              color: colorScheme.onPrimary,
              size: 24,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _refreshConcerns,
          child: Column(
            children: [
              // Search Bar
              Container(
                padding: EdgeInsets.all(4.w),
                child: SearchBarWidget(
                  onSearchChanged: (query) {
                    setState(() => _searchQuery = query);
                  },
                ),
              ),

              // Filter Chips
              Container(
                padding: EdgeInsets.symmetric(horizontal: 4.w),
                child: FilterChipsWidget(
                  selectedFilter: _selectedFilter,
                  onFilterChanged: (filter) {
                    setState(() => _selectedFilter = filter);
                  },
                ),
              ),

              SizedBox(height: 2.h),

              // Concerns List
              Expanded(
                child: _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _filteredConcerns.isEmpty
                        ? const EmptyStateWidget()
                        : ListView.builder(
                            padding: EdgeInsets.symmetric(horizontal: 4.w),
                            itemCount: _filteredConcerns.length,
                            itemBuilder: (context, index) {
                              final concern = _filteredConcerns[index];
                              return ConcernCardWidget(
                                concern: concern,
                                onTap: () {
                                  Navigator.pushNamed(
                                    context,
                                    AppRoutes.concernDetail,
                                    arguments: concern['id'],
                                  );
                                },
                              );
                            },
                          ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.submitConcern);
        },
        icon: CustomIconWidget(
          iconName: 'add',
          color: colorScheme.onPrimary,
          size: 20,
        ),
        label: Text(
          'Submit New Concern',
          style: theme.textTheme.labelMedium?.copyWith(
            color: colorScheme.onPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: colorScheme.primary,
      ),
    );
  }
}
