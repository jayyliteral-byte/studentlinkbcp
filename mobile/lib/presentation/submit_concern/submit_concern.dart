import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/anonymous_toggle_widget.dart';
import './widgets/department_dropdown_widget.dart';
import './widgets/facilities_dropdown_widget.dart';
import './widgets/file_attachment_widget.dart';
import './widgets/priority_selector_widget.dart';

class SubmitConcern extends StatefulWidget {
  const SubmitConcern({super.key});

  @override
  State<SubmitConcern> createState() => _SubmitConcernState();
}

class _SubmitConcernState extends State<SubmitConcern>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _scrollController = ScrollController();

  String? _selectedDepartment;
  String? _selectedFacility;
  String _selectedPriority = 'Medium';
  bool _isAnonymous = false;
  List<Map<String, dynamic>> _attachments = [];
  bool _isSubmitting = false;
  bool _hasUnsavedChanges = false;

  // Validation errors
  String? _departmentError;
  String? _titleError;
  String? _descriptionError;

  // Character limits
  static const int _titleMaxLength = 100;
  static const int _descriptionMaxLength = 1000;

  // Auto-save timer
  DateTime _lastAutoSave = DateTime.now();
  static const Duration _autoSaveInterval = Duration(seconds: 30);

  @override
  void initState() {
    super.initState();
    _titleController.addListener(_onFormChanged);
    _descriptionController.addListener(_onFormChanged);
    _startAutoSaveTimer();
    _handlePreSelectedDepartment();
  }

  void _handlePreSelectedDepartment() {
    // Check if department was pre-selected from student services
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (args != null && args['preSelectedDepartment'] != null) {
      setState(() {
        _selectedDepartment = args['preSelectedDepartment'];
        _hasUnsavedChanges = true;
      });
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onFormChanged() {
    setState(() {
      _hasUnsavedChanges = true;
    });
    _clearValidationErrors();
  }

  void _clearValidationErrors() {
    if (_departmentError != null ||
        _titleError != null ||
        _descriptionError != null) {
      setState(() {
        _departmentError = null;
        _titleError = null;
        _descriptionError = null;
      });
    }
  }

  void _startAutoSaveTimer() {
    Future.delayed(_autoSaveInterval, () {
      if (mounted && _hasUnsavedChanges) {
        _saveDraft(showSnackBar: false);
        _startAutoSaveTimer();
      }
    });
  }

  bool _validateForm() {
    bool isValid = true;

    setState(() {
      _departmentError = null;
      _titleError = null;
      _descriptionError = null;
    });

    if (_selectedDepartment == null || _selectedDepartment!.isEmpty) {
      setState(
          () => _departmentError = 'Please select a department or service');
      isValid = false;
    }

    if (_titleController.text.trim().isEmpty) {
      setState(() => _titleError = 'Please enter a concern title');
      isValid = false;
    } else if (_titleController.text.trim().length < 10) {
      setState(() => _titleError = 'Title must be at least 10 characters');
      isValid = false;
    }

    if (_descriptionController.text.trim().isEmpty) {
      setState(() => _descriptionError = 'Please describe your concern');
      isValid = false;
    } else if (_descriptionController.text.trim().length < 20) {
      setState(() =>
          _descriptionError = 'Description must be at least 20 characters');
      isValid = false;
    }

    return isValid;
  }

  Future<void> _submitConcern() async {
    if (!_validateForm()) {
      _scrollToFirstError();
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      final trackingNumber =
          'BLC${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}';

      if (mounted) {
        _showSuccessDialog(trackingNumber);
        _resetForm();
      }
    } catch (e) {
      if (mounted) {
        _showErrorSnackBar('Failed to submit concern. Please try again.');
      }
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  void _scrollToFirstError() {
    if (_departmentError != null) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _saveDraft({bool showSnackBar = true}) async {
    if (_titleController.text.trim().isEmpty &&
        _descriptionController.text.trim().isEmpty) {
      return;
    }

    try {
      // Simulate saving draft locally
      await Future.delayed(const Duration(milliseconds: 500));

      setState(() {
        _hasUnsavedChanges = false;
        _lastAutoSave = DateTime.now();
      });

      if (showSnackBar && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                CustomIconWidget(
                  iconName: 'save',
                  color: Colors.white,
                  size: 16,
                ),
                SizedBox(width: 2.w),
                Text('Draft saved successfully'),
              ],
            ),
            backgroundColor: AppTheme.successGreen,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      if (showSnackBar && mounted) {
        _showErrorSnackBar('Failed to save draft');
      }
    }
  }

  void _resetForm() {
    _titleController.clear();
    _descriptionController.clear();
    setState(() {
      _selectedDepartment = null;
      _selectedFacility = null;
      _selectedPriority = 'Medium';
      _isAnonymous = false;
      _attachments.clear();
      _hasUnsavedChanges = false;
      _departmentError = null;
      _titleError = null;
      _descriptionError = null;
    });
  }

  void _showSuccessDialog(String trackingNumber) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Container(
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: AppTheme.successGreen.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: CustomIconWidget(
                iconName: 'check_circle',
                color: AppTheme.successGreen,
                size: 24,
              ),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(
                'Concern Submitted',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your concern has been successfully submitted and will be reviewed within 24-48 hours.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            SizedBox(height: 2.h),
            Container(
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: Theme.of(context)
                    .colorScheme
                    .primary
                    .withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tracking Number',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  SizedBox(height: 0.5.h),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          trackingNumber,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          Clipboard.setData(
                              ClipboardData(text: trackingNumber));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('Tracking number copied')),
                          );
                        },
                        icon: CustomIconWidget(
                          iconName: 'copy',
                          color: Theme.of(context).colorScheme.primary,
                          size: 16,
                        ),
                        tooltip: 'Copy tracking number',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              'Expected Response Timeline:',
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            SizedBox(height: 0.5.h),
            Text(
              _getExpectedTimeline(),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/home-dashboard',
                (route) => false,
              );
            },
            child: const Text('Go to Home'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              _resetForm();
            },
            child: const Text('Submit Another'),
          ),
        ],
      ),
    );
  }

  String _getExpectedTimeline() {
    switch (_selectedPriority) {
      case 'Urgent':
        return 'Within 2-4 hours during business hours';
      case 'High':
        return 'Within 24 hours';
      case 'Medium':
        return 'Within 2-3 business days';
      case 'Low':
        return 'Within 5-7 business days';
      default:
        return 'Within 2-3 business days';
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
    );
  }

  Future<bool> _onWillPop() async {
    if (!_hasUnsavedChanges) return true;

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Unsaved Changes'),
        content: const Text(
          'You have unsaved changes. Do you want to save as draft before leaving?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Discard'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop(false);
              await _saveDraft();
              if (mounted) {
                Navigator.of(context).pop(true);
              }
            },
            child: const Text('Save Draft'),
          ),
        ],
      ),
    );

    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Using deprecated WillPopScope intentionally for compatibility with current Flutter SDK.
    // TODO: Migrate to PopScope when the project targets a Flutter version where PopScope
    // has a stable API in this codebase.
    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        backgroundColor: AppTheme.backgroundLight,
        appBar: AppBar(
          title: const Text('Submit Concern'),
          leading: IconButton(
            onPressed: () async {
              final canPop = await _onWillPop();
              if (canPop && mounted) {
                Navigator.of(context).pop();
              }
            },
            icon: CustomIconWidget(
              iconName: 'arrow_back_ios',
              color: colorScheme.onPrimary,
              size: 20,
            ),
          ),
          actions: [
            if (_hasUnsavedChanges)
              TextButton.icon(
                onPressed: _saveDraft,
                icon: CustomIconWidget(
                  iconName: 'save',
                  color: colorScheme.onPrimary,
                  size: 16,
                ),
                label: Text(
                  'Save Draft',
                  style: TextStyle(color: colorScheme.onPrimary),
                ),
              ),
          ],
        ),
        body: SafeArea(
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              controller: _scrollController,
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Info
                  Container(
                    padding: EdgeInsets.all(4.w),
                    decoration: BoxDecoration(
                      color: colorScheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: colorScheme.primary.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'info_outline',
                          color: colorScheme.primary,
                          size: 24,
                        ),
                        SizedBox(width: 3.w),
                        Expanded(
                          child: Text(
                            'Submit your concerns or requests to the appropriate department. All submissions are tracked and you\'ll receive updates on progress.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 3.h),

                  // Department Selection
                  DepartmentDropdownWidget(
                    selectedDepartment: _selectedDepartment,
                    onChanged: (value) {
                      setState(() {
                        _selectedDepartment = value;
                        _hasUnsavedChanges = true;
                      });
                      _clearValidationErrors();
                    },
                    errorText: _departmentError,
                  ),
                  SizedBox(height: 3.h),

                  // Facility Selection
                  FacilitiesDropdownWidget(
                    selectedFacility: _selectedFacility,
                    onChanged: (value) {
                      setState(() {
                        _selectedFacility = value;
                        _hasUnsavedChanges = true;
                      });
                    },
                  ),
                  SizedBox(height: 3.h),

                  // Concern Title
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Concern Title *',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colorScheme.onSurface,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 1.h),
                      TextFormField(
                        controller: _titleController,
                        maxLength: _titleMaxLength,
                        decoration: InputDecoration(
                          hintText:
                              'Brief summary of your concern (e.g., "Internet connectivity issue in IT lab")',
                          errorText: _titleError,
                          counterText:
                              '${_titleController.text.length}/$_titleMaxLength',
                        ),
                        textInputAction: TextInputAction.next,
                      ),
                    ],
                  ),
                  SizedBox(height: 3.h),

                  // Priority Level
                  PrioritySelectorWidget(
                    selectedPriority: _selectedPriority,
                    onChanged: (value) {
                      setState(() {
                        _selectedPriority = value;
                        _hasUnsavedChanges = true;
                      });
                    },
                  ),
                  SizedBox(height: 3.h),

                  // Concern Description
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Detailed Description *',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colorScheme.onSurface,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 1.h),
                      TextFormField(
                        controller: _descriptionController,
                        maxLines: 6,
                        maxLength: _descriptionMaxLength,
                        decoration: InputDecoration(
                          hintText:
                              'Please provide detailed information about your concern. Include:\n'
                              '• What happened or what you need help with\n'
                              '• When did this occur\n'
                              '• Steps you\'ve already taken (if any)\n'
                              '• Any error messages or specific details',
                          errorText: _descriptionError,
                          counterText:
                              '${_descriptionController.text.length}/$_descriptionMaxLength',
                          alignLabelWithHint: true,
                        ),
                        textInputAction: TextInputAction.newline,
                      ),
                    ],
                  ),
                  SizedBox(height: 3.h),

                  // File Attachments
                  FileAttachmentWidget(
                    attachments: _attachments,
                    onAttachmentsChanged: (attachments) {
                      setState(() {
                        _attachments = attachments;
                        _hasUnsavedChanges = true;
                      });
                    },
                  ),
                  SizedBox(height: 3.h),

                  // Anonymous Toggle
                  AnonymousToggleWidget(
                    isAnonymous: _isAnonymous,
                    onChanged: (value) {
                      setState(() {
                        _isAnonymous = value;
                        _hasUnsavedChanges = true;
                      });
                    },
                  ),
                  SizedBox(height: 4.h),

                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isSubmitting ? null : _submitConcern,
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: _isSubmitting
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 5.w,
                                  height: 5.w,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      colorScheme.onPrimary,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 3.w),
                                Text(
                                  'Submitting...',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    color: colorScheme.onPrimary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CustomIconWidget(
                                  iconName: 'send',
                                  color: colorScheme.onPrimary,
                                  size: 20,
                                ),
                                SizedBox(width: 2.w),
                                Text(
                                  'Submit Concern',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    color: colorScheme.onPrimary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                  SizedBox(height: 2.h),

                  // Auto-save indicator
                  if (_hasUnsavedChanges)
                    Center(
                      child: Text(
                        'Auto-save every 30 seconds • Last saved: ${_formatLastSaveTime()}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  SizedBox(height: 2.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _formatLastSaveTime() {
    final now = DateTime.now();
    final difference = now.difference(_lastAutoSave);

    if (difference.inMinutes < 1) {
      return 'just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else {
      return '${difference.inHours}h ago';
    }
  }
}
