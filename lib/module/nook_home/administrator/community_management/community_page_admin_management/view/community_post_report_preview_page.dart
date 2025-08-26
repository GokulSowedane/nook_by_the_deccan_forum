import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/community_post_model/post_report_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/community_page_admin_management/controller/community_post_reports_controller.dart';

class CommunityPostReportPreviewPage extends StatefulWidget {
  final PostReportModel report;
  const CommunityPostReportPreviewPage({super.key, required this.report});

  @override
  State<CommunityPostReportPreviewPage> createState() =>
      _CommunityPostReportPreviewPageState();
}

class _CommunityPostReportPreviewPageState
    extends State<CommunityPostReportPreviewPage>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Try to find the controller, if not found, create it
    CommunityPostReportsController controller;
    try {
      controller = Get.find<CommunityPostReportsController>();
    } catch (e) {
      controller = Get.put(CommunityPostReportsController());
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: _buildAppBar(),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildHeaderSection(),
                const SizedBox(height: 16),
                _buildReportDetailsCard(),
                const SizedBox(height: 16),
                _buildPostContentCard(),
                const SizedBox(height: 16),
                _buildUserInfoCard(),
                const SizedBox(height: 16),
                _buildStatusCard(),
                const SizedBox(height: 24),
                if (widget.report.status == 'pending')
                  _buildActionButton(controller),
                SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      elevation: 0,

      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => Get.back(),
      ),
      title: Text('Report Details'),
    );
  }

  Widget _buildHeaderSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              _buildStatusBadge(widget.report.status),
              const Spacer(),
              _buildPriorityIndicator(widget.report.reason),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            widget.report.reason,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Reported ${_getTimeAgo(widget.report.reportedAt)}',
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildReportDetailsCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.report_problem,
                color: ColorConstant.nookBlue,
                size: 20,
              ),
              const SizedBox(width: 8),
              const Text(
                'Report Details',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildDetailRow('Reason', widget.report.reason),
          if (widget.report.additionalInfo != null &&
              widget.report.additionalInfo!.isNotEmpty)
            _buildDetailRow('Additional Info', widget.report.additionalInfo!),
        ],
      ),
    );
  }

  Widget _buildPostContentCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.article, color: ColorConstant.nookBlue, size: 20),
              const SizedBox(width: 8),
              const Text(
                'Reported Post',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.withOpacity(0.2)),
            ),
            child: Text(
              widget.report.postContent,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserInfoCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.people, color: ColorConstant.nookBlue, size: 20),
              const SizedBox(width: 8),
              const Text(
                'User Information',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildUserInfo(
                  widget.report.reporterName,
                  widget.report.reporterImage,
                  'Reported by',
                  Icons.person_outline,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildUserInfo(
                  widget.report.postAuthorName,
                  '', // Post author image not available
                  'Post by',
                  Icons.edit,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.admin_panel_settings,
                color: ColorConstant.nookBlue,
                size: 20,
              ),
              const SizedBox(width: 8),
              const Text(
                'Admin Status',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildDetailRow('Status', widget.report.status.capitalize!),
          if (widget.report.adminAction != null)
            _buildDetailRow(
              'Action Taken',
              _getActionText(widget.report.adminAction!),
            ),
          if (widget.report.adminNotes != null)
            _buildDetailRow('Admin Notes', widget.report.adminNotes!),
          if (widget.report.reviewedBy != null)
            _buildDetailRow('Reviewed by', widget.report.reviewedBy!),
          if (widget.report.reviewedAt != null)
            _buildDetailRow(
              'Reviewed at',
              _getTimeAgo(widget.report.reviewedAt!),
            ),
        ],
      ),
    );
  }

  Widget _buildActionButton(CommunityPostReportsController controller) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {
          _showActionDialog(context, controller, widget.report);
        },
        icon: const Icon(Icons.gavel),
        label: const Text(
          'Take Action',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorConstant.nookBlue,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _getStatusColor(status).withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _getStatusColor(status).withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _getStatusIcon(status),
            size: 14,
            color: _getStatusColor(status),
          ),
          const SizedBox(width: 4),
          Text(
            status.capitalize!,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: _getStatusColor(status),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriorityIndicator(String reason) {
    bool isHighPriority =
        reason.contains('Violence') ||
        reason.contains('Hate speech') ||
        reason.contains('Harassment');

    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color:
            isHighPriority
                ? Colors.red.withOpacity(0.1)
                : Colors.green.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        isHighPriority ? Icons.priority_high : Icons.low_priority,
        size: 16,
        color: isHighPriority ? Colors.red : Colors.green,
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserInfo(
    String name,
    String imageUrl,
    String label,
    IconData icon,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: ColorConstant.nookBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child:
                  imageUrl.isNotEmpty
                      ? ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.network(
                          imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(
                              icon,
                              size: 20,
                              color: ColorConstant.nookBlue,
                            );
                          },
                        ),
                      )
                      : Icon(icon, size: 20, color: ColorConstant.nookBlue),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'pending':
        return Colors.orange;
      case 'reviewed':
        return ColorConstant.nookBlue;
      case 'resolved':
        return Colors.green;
      case 'dismissed':
        return Colors.grey;
      default:
        return Colors.grey;
    }
  }

  IconData _getStatusIcon(String status) {
    switch (status) {
      case 'pending':
        return Icons.pending_actions;
      case 'reviewed':
        return Icons.visibility;
      case 'resolved':
        return Icons.check_circle;
      case 'dismissed':
        return Icons.cancel;
      default:
        return Icons.report_problem;
    }
  }

  String _getTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 365) {
      return '${(difference.inDays / 365).floor()}y ago';
    } else if (difference.inDays > 30) {
      return '${(difference.inDays / 30).floor()}mo ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }

  String _getActionText(String? action) {
    switch (action) {
      case 'warn_user':
        return 'User Warned';
      case 'delete_post':
        return 'Post Deleted';
      case 'ban_user':
        return 'User Banned';
      case 'no_action':
        return 'No Action Taken';
      default:
        return 'No Action';
    }
  }

  void _showActionDialog(
    BuildContext context,
    CommunityPostReportsController controller,
    PostReportModel report,
  ) {
    String selectedAction = 'no_action';
    final notesController = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: false, // Prevent dismissing by tapping outside
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Row(
              children: [
                Icon(Icons.gavel, color: ColorConstant.nookBlue, size: 24),
                const SizedBox(width: 8),
                const Text(
                  'Admin Action',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: ColorConstant.nookBlue.withOpacity(0.3),
                    ),
                  ),
                  child: DropdownButtonFormField<String>(
                    value: selectedAction,
                    decoration: InputDecoration(
                      labelText: 'Select Action',
                      border: InputBorder.none,
                      prefixIcon: Icon(
                        Icons.admin_panel_settings,
                        color: ColorConstant.nookBlue,
                      ),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'no_action',
                        child: Text('No Action'),
                      ),
                      DropdownMenuItem(
                        value: 'warn_user',
                        child: Text('Warn User'),
                      ),
                      DropdownMenuItem(
                        value: 'delete_post',
                        child: Text('Delete Post'),
                      ),
                      DropdownMenuItem(
                        value: 'ban_user',
                        child: Text('Ban User'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) selectedAction = value;
                    },
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: notesController,
                  decoration: InputDecoration(
                    labelText: 'Admin Notes (optional)',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    prefixIcon: Icon(Icons.note, color: ColorConstant.nookBlue),
                  ),
                  maxLines: 3,
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  'Cancel',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  // Close the action dialog
                  Navigator.of(context).pop();

                  // Show loading dialog
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (BuildContext context) {
                      return WillPopScope(
                        onWillPop: () async => false, // Prevent back button
                        child: AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  ColorConstant.nookBlue,
                                ),
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'Updating Report...',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Please wait while we process your action.',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[600],
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );

                  try {
                    // Update the report status
                    await controller.updateReportStatus(
                      report.id,
                      'resolved',
                      selectedAction,
                      notesController.text.trim().isEmpty
                          ? null
                          : notesController.text.trim(),
                    );

                    // Check if the widget is still mounted before proceeding
                    if (!mounted) return;

                    // Close loading dialog safely
                    if (Navigator.canPop(context)) {
                      Navigator.of(context).pop();
                    }

                    // Show success dialog
                    await _showSuccessDialog(context, selectedAction);

                    // Go back to previous page safely
                    if (mounted && Navigator.canPop(context)) {
                      Get.back();
                    }
                  } catch (e) {
                    // Check if the widget is still mounted before proceeding
                    if (!mounted) return;

                    // Close loading dialog safely
                    if (Navigator.canPop(context)) {
                      Navigator.of(context).pop();
                    }

                    // Show error dialog
                    await _showErrorDialog(context, e.toString());
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorConstant.nookBlue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Submit'),
              ),
            ],
          ),
    );
  }

  Future<void> _showSuccessDialog(BuildContext context, String action) async {
    String actionText = '';
    String message = '';
    IconData icon = Icons.check_circle;

    switch (action) {
      case 'delete_post':
        actionText = 'Post Deleted';
        message = 'The post has been successfully deleted.';
        icon = Icons.delete_forever;
        break;
      case 'ban_user':
        actionText = 'User Banned';
        message = 'The user has been successfully banned from this community.';
        icon = Icons.block;
        break;
      case 'warn_user':
        actionText = 'User Warned';
        message = 'The user has been successfully warned.';
        icon = Icons.warning;
        break;
      case 'no_action':
        actionText = 'Report Resolved';
        message = 'The report has been successfully resolved.';
        icon = Icons.check_circle;
        break;
      default:
        actionText = 'Action Completed';
        message = 'The action has been successfully completed.';
    }

    // Check if widget is still mounted before showing dialog
    if (!mounted) return;

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              Icon(icon, color: Colors.green, size: 24),
              const SizedBox(width: 8),
              Text(
                actionText,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          content: Text(message, style: const TextStyle(fontSize: 14)),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Navigate back after success dialog is closed
                if (mounted) {
                  Get.back();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorConstant.nookBlue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showErrorDialog(BuildContext context, String error) async {
    // Check if widget is still mounted before showing dialog
    if (!mounted) return;

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              Icon(Icons.error, color: Colors.red, size: 24),
              const SizedBox(width: 8),
              const Text(
                'Error',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Failed to update report status.',
                style: TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 8),
              Text(
                'Error: $error',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}
