import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:nook_by_the_deccan_forum/data/models/ask_for_help/ask_for_support_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/community_management/community_admin_support/controller/community_admin_support_controller.dart';

class CommunityAdminSupportPreviewPage extends StatefulWidget {
  final AskForSupportModel supportRequest;

  const CommunityAdminSupportPreviewPage({
    super.key,
    required this.supportRequest,
  });

  @override
  State<CommunityAdminSupportPreviewPage> createState() =>
      _CommunityAdminSupportPreviewPageState();
}

class _CommunityAdminSupportPreviewPageState
    extends State<CommunityAdminSupportPreviewPage> {
  final CommunityAdminSupportController controller =
      Get.find<CommunityAdminSupportController>();
  final TextEditingController _replyController = TextEditingController();
  bool _isSubmitting = false;
  String? _submittedReply;

  @override
  void dispose() {
    _replyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isCompleted = widget.supportRequest.chatStatus == 'completed';
    final isRejected = widget.supportRequest.adminApprovalStatus == 'rejected';
    final reply =
        _submittedReply ?? widget.supportRequest.professionalReview ?? '';
    return Scaffold(
      appBar: AppBar(
        title: const Text('Support Request Details'),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        titleTextStyle: const TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildUserInfoCard(),
            const SizedBox(height: 16),
            _buildSupportDetailsCard(),
            const SizedBox(height: 16),
            _buildRequestContentCard(),
            const SizedBox(height: 16),
            if (widget.supportRequest.assinedProfessionalId != null)
              _buildProfessionalInfoCard(),
            const SizedBox(height: 16),
            _buildAdminReplySection(reply),
            const SizedBox(height: 16),
            if (!isCompleted && !isRejected) _buildAdminReplyInputBox(),
          ],
        ),
      ),
    );
  }

  Widget _buildUserInfoCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage:
                      widget.supportRequest.userimageURL.isNotEmpty
                          ? NetworkImage(widget.supportRequest.userimageURL)
                          : null,
                  backgroundColor: Colors.grey[200],
                  child:
                      widget.supportRequest.userimageURL.isEmpty
                          ? const Icon(
                            Icons.person,
                            color: Colors.grey,
                            size: 30,
                          )
                          : null,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.supportRequest.userName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.supportRequest.userEmail,
                        style: TextStyle(color: Colors.grey[600], fontSize: 14),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.supportRequest.userMobile,
                        style: TextStyle(color: Colors.grey[600], fontSize: 14),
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

  Widget _buildSupportDetailsCard() {
    final date = DateFormat(
      'dd MMM yyyy',
    ).format(widget.supportRequest.createdAt);
    final time = DateFormat('hh:mm a').format(widget.supportRequest.createdAt);

    Color statusColor;
    String statusText;

    switch (widget.supportRequest.adminApprovalStatus) {
      case 'pending':
        statusColor = Colors.orange;
        statusText = 'Pending';
        break;
      case 'approved':
        statusColor = Colors.green;
        statusText = 'Approved';
        break;
      case 'rejected':
        statusColor = Colors.red;
        statusText = 'Rejected';
        break;
      default:
        statusColor = Colors.grey;
        statusText = 'Unknown';
    }

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Support Details',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: statusColor),
                  ),
                  child: Text(
                    statusText,
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildDetailRow(
              'Support Type',
              widget.supportRequest.typeOfSuppport,
            ),
            const SizedBox(height: 8),
            _buildDetailRow(
              'Professional Needed',
              widget.supportRequest.typeOfProfessionalNeeded,
            ),
            const SizedBox(height: 8),
            _buildDetailRow('Chat Status', widget.supportRequest.chatStatus),
            const SizedBox(height: 8),
            _buildDetailRow('Requested On', '$date at $time'),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.grey[700],
              fontSize: 14,
            ),
          ),
        ),
        Expanded(child: Text(value, style: const TextStyle(fontSize: 14))),
      ],
    );
  }

  Widget _buildRequestContentCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Request Content',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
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
                widget.supportRequest.postContent,
                style: const TextStyle(fontSize: 14, height: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfessionalInfoCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Assigned Professional',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundImage:
                      widget.supportRequest.assinedProfessionalImageURL !=
                                  null &&
                              widget
                                  .supportRequest
                                  .assinedProfessionalImageURL!
                                  .isNotEmpty
                          ? NetworkImage(
                            widget.supportRequest.assinedProfessionalImageURL!,
                          )
                          : null,
                  backgroundColor: Colors.grey[200],
                  child:
                      (widget.supportRequest.assinedProfessionalImageURL ==
                                  null ||
                              widget
                                  .supportRequest
                                  .assinedProfessionalImageURL!
                                  .isEmpty)
                          ? const Icon(Icons.person, color: Colors.grey)
                          : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Professional ID: ${widget.supportRequest.assinedProfessionalId}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                      if (widget.supportRequest.assinedProfessionalemail !=
                          null)
                        Text(
                          'Email: ${widget.supportRequest.assinedProfessionalemail}',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      if (widget.supportRequest.assinedProfessionalphone !=
                          null)
                        Text(
                          'Phone: ${widget.supportRequest.assinedProfessionalphone}',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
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

  Widget _buildAdminReplySection(String reply) {
    if (reply.isEmpty) {
      return const Text(
        'No reply from admin yet.',
        style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
      );
    }
    return Card(
      color: Colors.green[50],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Admin Reply',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 8),
            Text(reply, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _buildAdminReplyInputBox() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Reply to User',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _replyController,
          minLines: 2,
          maxLines: 5,
          decoration: InputDecoration(
            hintText: 'Type your reply here...',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _isSubmitting ? null : _onSubmitReply,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child:
                _isSubmitting
                    ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                    : const Text('Submit'),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: _isSubmitting ? null : _onReject,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Reject'),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: _isSubmitting ? null : _onMarkCompleted,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Mark as Completed'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _onSubmitReply() async {
    if (_replyController.text.trim().isEmpty) {
      Get.snackbar(
        'Error',
        'Reply cannot be empty',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }
    setState(() => _isSubmitting = true);
    // TODO: Implement actual update logic (e.g., call controller to update reply in Firestore)
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _isSubmitting = false;
      _submittedReply = _replyController.text.trim();
    });
    Get.snackbar(
      'Success',
      'Reply submitted',
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
    _replyController.clear();
  }

  void _onReject() async {
    setState(() => _isSubmitting = true);
    // TODO: Implement actual reject logic (e.g., call controller to update status in Firestore)
    await Future.delayed(const Duration(seconds: 1));
    setState(() => _isSubmitting = false);
    Get.snackbar(
      'Request Rejected',
      'The request has been rejected.',
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }

  void _onMarkCompleted() async {
    setState(() => _isSubmitting = true);
    // TODO: Implement actual mark as completed logic (e.g., call controller to update status in Firestore)
    await Future.delayed(const Duration(seconds: 1));
    setState(() => _isSubmitting = false);
    Get.snackbar(
      'Marked as Completed',
      'The request has been marked as completed.',
      backgroundColor: Colors.purple,
      colorText: Colors.white,
    );
  }
}
