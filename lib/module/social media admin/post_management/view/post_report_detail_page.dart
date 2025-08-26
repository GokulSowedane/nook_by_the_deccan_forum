import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/community_post_model/post_report_model.dart';
import 'package:nook_by_the_deccan_forum/module/social%20media%20admin/post_management/controller/post_reports_controller.dart';

class PostReportDetailPage extends StatefulWidget {
  final PostReportModel report;
  final String nookID;
  final PostReportsController controller;

  const PostReportDetailPage({
    super.key,
    required this.report,
    required this.nookID,
    required this.controller,
  });

  @override
  State<PostReportDetailPage> createState() => _PostReportDetailPageState();
}

class _PostReportDetailPageState extends State<PostReportDetailPage> {
  final TextEditingController _adminNotesController = TextEditingController();
  String? _selectedAction;
  String? _selectedStatus;

  @override
  void initState() {
    super.initState();
    _adminNotesController.text = widget.report.adminNotes ?? '';
    _selectedAction = widget.report.adminAction;
    _selectedStatus = widget.report.status;
  }

  @override
  void dispose() {
    _adminNotesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Report Details',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: ColorConstant.nookBlue,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildStatusCard(),
            const SizedBox(height: 16),
            _buildReporterInfo(),
            const SizedBox(height: 16),
            _buildPostInfo(),
            const SizedBox(height: 16),
            _buildReportDetails(),
            const SizedBox(height: 16),
            _buildAdminActions(),
            const SizedBox(height: 24),
            _buildActionButtons(),
            SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(
              Icons.report_problem,
              color: _getStatusColor(widget.report.status),
              size: 32,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Status: ${_getStatusText(widget.report.status)}',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: _getStatusColor(widget.report.status),
                    ),
                  ),
                  if (widget.report.adminAction != null)
                    Text(
                      'Action: ${_getAdminActionText(widget.report.adminAction!)}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: _getAdminActionColor(widget.report.adminAction!),
                      ),
                    ),
                  if (widget.report.reviewedAt != null)
                    Text(
                      'Reviewed: ${DateFormat('MMM dd, yyyy HH:mm').format(widget.report.reviewedAt!)}',
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReporterInfo() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Reporter Information',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.grey[300],
                  backgroundImage:
                      widget.report.reporterImage.isNotEmpty
                          ? NetworkImage(widget.report.reporterImage)
                          : null,
                  child:
                      widget.report.reporterImage.isEmpty
                          ? Text(
                            widget.report.reporterName.isNotEmpty
                                ? widget.report.reporterName[0].toUpperCase()
                                : '?',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          )
                          : null,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.report.reporterName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Reported on ${DateFormat('MMM dd, yyyy HH:mm').format(widget.report.reportedAt)}',
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPostInfo() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Reported Post',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.grey[300],
                  child: Text(
                    widget.report.postAuthorName.isNotEmpty
                        ? widget.report.postAuthorName[0].toUpperCase()
                        : '?',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.report.postAuthorName,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Post ID: ${widget.report.postId}',
                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Text(
                widget.report.postContent,
                style: const TextStyle(fontSize: 14, height: 1.4),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReportDetails() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Report Details',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildDetailRow('Reason', widget.report.reason),
            if (widget.report.additionalInfo != null &&
                widget.report.additionalInfo!.isNotEmpty)
              _buildDetailRow('Additional Info', widget.report.additionalInfo!),
            if (widget.report.adminAction != null)
              _buildDetailRow(
                'Admin Action',
                _getAdminActionText(widget.report.adminAction!),
              ),
            if (widget.report.adminNotes != null &&
                widget.report.adminNotes!.isNotEmpty)
              _buildDetailRow('Admin Notes', widget.report.adminNotes!),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildAdminActions() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Admin Actions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedStatus,
              decoration: const InputDecoration(
                labelText: 'Update Status',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'pending', child: Text('Pending')),
                DropdownMenuItem(value: 'resolved', child: Text('Resolved')),
                DropdownMenuItem(value: 'dismissed', child: Text('Dismissed')),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedStatus = value;
                });
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedAction,
              decoration: const InputDecoration(
                labelText: 'Admin Action',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: null, child: Text('No Action')),
                DropdownMenuItem(
                  value: 'delete_post',
                  child: Text('Delete Post'),
                ),
                DropdownMenuItem(value: 'warn_user', child: Text('Warn User')),
                DropdownMenuItem(
                  value: 'dismiss_report',
                  child: Text('Dismiss Report'),
                ),
                DropdownMenuItem(value: 'ban_user', child: Text('Ban User')),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedAction = value;
                  // Auto-update status based on action
                  if (value == 'delete_post' || value == 'ban_user') {
                    _selectedStatus = 'resolved';
                  } else if (value == 'warn_user') {
                    _selectedStatus = 'resolved';
                  } else if (value == 'dismiss_report') {
                    _selectedStatus = 'dismissed';
                  }
                });
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _adminNotesController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Admin Notes',
                border: OutlineInputBorder(),
                hintText: 'Add any additional notes...',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: _updateReport,
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorConstant.nookBlue,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'Update Report',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _updateReport() async {
    if (_selectedStatus == null) {
      Get.snackbar(
        'Error',
        'Please select a status',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Show confirmation dialog for destructive actions
    if (_selectedAction == 'delete_post' || _selectedAction == 'ban_user') {
      final confirmed = await _showConfirmationDialog();
      if (!confirmed) return;
    }

    await widget.controller.updateReportStatus(
      nookID: widget.nookID,
      reportId: widget.report.id,
      status: _selectedStatus!,
      adminAction: _selectedAction,
      adminNotes: _adminNotesController.text.trim(),
    );

    // Show success dialog before going back to listing page
    await _showSuccessDialog();

    Get.close(2);
  }

  Future<bool> _showConfirmationDialog() async {
    String actionText = '';
    String message = '';

    if (_selectedAction == 'delete_post') {
      actionText = 'Delete Post';
      message =
          'Are you sure you want to delete this post? This action cannot be undone.';
    } else if (_selectedAction == 'ban_user') {
      actionText = 'Ban User';
      message =
          'Are you sure you want to ban this user? They will no longer be able to access this community.';
    }

    final result = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Confirm $actionText'),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: Text(actionText),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }

  Future<void> _showSuccessDialog() async {
    String actionText = '';
    String message = '';

    if (_selectedAction == 'delete_post') {
      actionText = 'Post Deleted';
      message = 'The post has been successfully deleted.';
    } else if (_selectedAction == 'ban_user') {
      actionText = 'User Banned';
      message = 'The user has been successfully banned from this community.';
    } else if (_selectedAction == 'warn_user') {
      actionText = 'User Warned';
      message = 'The user has been successfully warned.';
    } else if (_selectedAction == 'dismiss_report') {
      actionText = 'Report Dismissed';
      message = 'The report has been successfully dismissed.';
    } else {
      actionText = 'Action Completed';
      message = 'The action has been successfully completed.';
    }

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green, size: 24),
              SizedBox(width: 8),
              Text(actionText),
            ],
          ),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'pending':
        return Colors.orange;

      case 'resolved':
        return Colors.green;
      case 'dismissed':
        return Colors.grey;
      default:
        return Colors.black;
    }
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'pending':
        return 'Pending';

      case 'resolved':
        return 'Resolved';
      case 'dismissed':
        return 'Dismissed';
      default:
        return 'Unknown';
    }
  }

  String _getAdminActionText(String action) {
    switch (action) {
      case 'delete_post':
        return 'Delete Post';
      case 'warn_user':
        return 'Warn User';
      case 'dismiss_report':
        return 'Dismiss Report';
      case 'ban_user':
        return 'Ban User';
      default:
        return action;
    }
  }

  Color _getAdminActionColor(String action) {
    switch (action) {
      case 'delete_post':
        return Colors.red;
      case 'warn_user':
        return Colors.orange;
      case 'dismiss_report':
        return Colors.grey;
      case 'ban_user':
        return Colors.red;
      default:
        return Colors.black;
    }
  }
}
