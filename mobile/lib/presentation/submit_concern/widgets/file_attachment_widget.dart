import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class FileAttachmentWidget extends StatefulWidget {
  final List<Map<String, dynamic>> attachments;
  final Function(List<Map<String, dynamic>>) onAttachmentsChanged;

  const FileAttachmentWidget({
    super.key,
    required this.attachments,
    required this.onAttachmentsChanged,
  });

  @override
  State<FileAttachmentWidget> createState() => _FileAttachmentWidgetState();
}

class _FileAttachmentWidgetState extends State<FileAttachmentWidget> {
  final ImagePicker _imagePicker = ImagePicker();
  bool _isUploading = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Attachments',
          style: theme.textTheme.labelLarge?.copyWith(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 1.h),

        // Upload Area
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            border: Border.all(
              color: colorScheme.outline,
              style: BorderStyle.solid,
            ),
            borderRadius: BorderRadius.circular(8.0),
            color: colorScheme.surface,
          ),
          child: Column(
            children: [
              CustomIconWidget(
                iconName: 'cloud_upload',
                color: colorScheme.primary,
                size: 48,
              ),
              SizedBox(height: 2.h),
              Text(
                'Drag and drop files here or tap to browse',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 1.h),
              Text(
                'Supported: Images, PDF, DOC, DOCX (Max 10MB each)',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 2.h),

              // Upload Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _isUploading ? null : _pickFiles,
                      icon: CustomIconWidget(
                        iconName: 'attach_file',
                        color: colorScheme.primary,
                        size: 20,
                      ),
                      label: Text('Browse Files'),
                    ),
                  ),
                  SizedBox(width: 2.w),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _isUploading ? null : _pickImages,
                      icon: CustomIconWidget(
                        iconName: 'photo_camera',
                        color: colorScheme.primary,
                        size: 20,
                      ),
                      label: Text('Take Photo'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Upload Progress
        if (_isUploading) ...[
          SizedBox(height: 2.h),
          Container(
            padding: EdgeInsets.all(3.w),
            decoration: BoxDecoration(
              color: colorScheme.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 5.w,
                  height: 5.w,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(colorScheme.primary),
                  ),
                ),
                SizedBox(width: 3.w),
                Text(
                  'Uploading files...',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ],

        // Attached Files List
        if (widget.attachments.isNotEmpty) ...[
          SizedBox(height: 2.h),
          ...widget.attachments.asMap().entries.map((entry) {
            final index = entry.key;
            final attachment = entry.value;
            return _buildAttachmentItem(attachment, index, theme, colorScheme);
          }).toList(),
        ],
      ],
    );
  }

  Widget _buildAttachmentItem(
    Map<String, dynamic> attachment,
    int index,
    ThemeData theme,
    ColorScheme colorScheme,
  ) {
    final fileName = attachment['name'] as String;
    final fileSize = attachment['size'] as int;
    final fileType = attachment['type'] as String;
    final isImage = fileType.startsWith('image/');

    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        border: Border.all(color: colorScheme.outline.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(8.0),
        color: colorScheme.surface,
      ),
      child: Row(
        children: [
          // File Icon/Thumbnail
          Container(
            width: 12.w,
            height: 12.w,
            decoration: BoxDecoration(
              color: _getFileTypeColor(fileType).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Center(
              child: isImage
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(6.0),
                      child: kIsWeb
                          ? Image.memory(
                              attachment['bytes'],
                              width: 12.w,
                              height: 12.w,
                              fit: BoxFit.cover,
                            )
                          : Image.file(
                              File(attachment['path']),
                              width: 12.w,
                              height: 12.w,
                              fit: BoxFit.cover,
                            ),
                    )
                  : CustomIconWidget(
                      iconName: _getFileTypeIcon(fileType),
                      color: _getFileTypeColor(fileType),
                      size: 24,
                    ),
            ),
          ),
          SizedBox(width: 3.w),

          // File Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fileName,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 0.5.h),
                Text(
                  _formatFileSize(fileSize),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),

          // Remove Button
          IconButton(
            onPressed: () => _removeAttachment(index),
            icon: CustomIconWidget(
              iconName: 'close',
              color: colorScheme.error,
              size: 20,
            ),
            tooltip: 'Remove file',
          ),
        ],
      ),
    );
  }

  Future<void> _pickFiles() async {
    try {
      setState(() => _isUploading = true);

      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'txt'],
        allowMultiple: true,
      );

      if (result != null) {
        final newAttachments = <Map<String, dynamic>>[];

        for (final file in result.files) {
          if (file.size <= 10 * 1024 * 1024) {
            // 10MB limit
            newAttachments.add({
              'name': file.name,
              'size': file.size,
              'type': _getFileType(file.extension ?? ''),
              'path': file.path,
              'bytes': file.bytes,
            });
          }
        }

        if (newAttachments.isNotEmpty) {
          final updatedAttachments = [...widget.attachments, ...newAttachments];
          widget.onAttachmentsChanged(updatedAttachments);
        }
      }
    } catch (e) {
      _showErrorSnackBar('Failed to pick files. Please try again.');
    } finally {
      setState(() => _isUploading = false);
    }
  }

  Future<void> _pickImages() async {
    try {
      setState(() => _isUploading = true);

      if (!kIsWeb) {
        final permission = await Permission.camera.request();
        if (!permission.isGranted) {
          _showErrorSnackBar('Camera permission is required to take photos.');
          return;
        }
      }

      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.camera,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image != null) {
        final bytes = await image.readAsBytes();
        final newAttachment = {
          'name': image.name,
          'size': bytes.length,
          'type': 'image/${image.path.split('.').last}',
          'path': image.path,
          'bytes': bytes,
        };

        final updatedAttachments = [...widget.attachments, newAttachment];
        widget.onAttachmentsChanged(updatedAttachments);
      }
    } catch (e) {
      _showErrorSnackBar('Failed to capture image. Please try again.');
    } finally {
      setState(() => _isUploading = false);
    }
  }

  void _removeAttachment(int index) {
    final updatedAttachments = [...widget.attachments];
    updatedAttachments.removeAt(index);
    widget.onAttachmentsChanged(updatedAttachments);
  }

  String _getFileType(String extension) {
    switch (extension.toLowerCase()) {
      case 'pdf':
        return 'application/pdf';
      case 'doc':
      case 'docx':
        return 'application/msword';
      case 'txt':
        return 'text/plain';
      default:
        return 'application/octet-stream';
    }
  }

  String _getFileTypeIcon(String fileType) {
    if (fileType.startsWith('image/')) return 'image';
    if (fileType.contains('pdf')) return 'picture_as_pdf';
    if (fileType.contains('word') || fileType.contains('document'))
      return 'description';
    if (fileType.contains('text')) return 'text_snippet';
    return 'insert_drive_file';
  }

  Color _getFileTypeColor(String fileType) {
    if (fileType.startsWith('image/')) return Colors.green;
    if (fileType.contains('pdf')) return Colors.red;
    if (fileType.contains('word') || fileType.contains('document'))
      return Colors.blue;
    if (fileType.contains('text')) return Colors.orange;
    return Colors.grey;
  }

  String _formatFileSize(int bytes) {
    if (bytes < 1024) return '${bytes} B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
    );
  }
}
