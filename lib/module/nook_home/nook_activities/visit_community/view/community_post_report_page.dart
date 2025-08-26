import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/data/models/community_post_model/community_post_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/visit_community/controller/community_post_controller.dart';

class CommunityPostReportPage extends StatefulWidget {
  final CommunityPostModel post;
  final CommunityPostController controller;

  const CommunityPostReportPage({
    super.key,
    required this.post,
    required this.controller,
  });

  @override
  State<CommunityPostReportPage> createState() =>
      _CommunityPostReportPageState();
}

class _CommunityPostReportPageState extends State<CommunityPostReportPage> {
  final List<Map<String, dynamic>> _reportReasons = [
    {
      'value': 'Inappropriate content',
      'label': 'Inappropriate content',
      'description': 'Content that violates community guidelines',
      'icon': Icons.block,
    },
    {
      'value': 'Spam',
      'label': 'Spam',
      'description': 'Unwanted promotional or repetitive content',
      'icon': Icons.report,
    },
    {
      'value': 'Harassment',
      'label': 'Harassment',
      'description': 'Bullying, threats, or abusive behavior',
      'icon': Icons.warning,
    },
    {
      'value': 'False information',
      'label': 'False information',
      'description': 'Misleading or factually incorrect content',
      'icon': Icons.fact_check,
    },
    {
      'value': 'Violence',
      'label': 'Violence',
      'description': 'Content promoting violence or harm',
      'icon': Icons.security,
    },
    {
      'value': 'Other',
      'label': 'Other',
      'description': 'Other reasons not listed above',
      'icon': Icons.more_horiz,
    },
  ];

  String? _selectedReason;
  final TextEditingController _additionalInfoController =
      TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _additionalInfoController.dispose();
    super.dispose();
  }

  void _submitReport() async {
    if (_selectedReason == null) {
      Get.snackbar(
        'Error',
        'Please select a reason for reporting',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      await widget.controller.reportPost(
        widget.post,
        _selectedReason!,
        _additionalInfoController.text.trim().isEmpty
            ? null
            : _additionalInfoController.text.trim(),
      );

      Get.back();
      Get.snackbar(
        'Success',
        'Post reported successfully! Our team will review it shortly.',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 3),
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to submit report. Please try again.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
    } finally {
      setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Report Post'),
        backgroundColor: ColorConstant.nookBlue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Post preview
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 20,
                        backgroundImage:
                            widget.post.userImage.isNotEmpty
                                ? NetworkImage(widget.post.userImage)
                                : null,
                        child:
                            widget.post.userImage.isEmpty
                                ? Text(
                                  widget.post.username[0].toUpperCase(),
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                )
                                : null,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.post.username,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              widget.controller.getTimeAgo(
                                widget.post.createdAt,
                              ),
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
                  const SizedBox(height: 12),
                  Text(
                    widget.post.content,
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Report reason selection
            const Text(
              'Why are you reporting this post?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            ..._reportReasons.map((reason) => _buildReasonCard(reason)),

            const SizedBox(height: 24),

            // Additional information
            const Text(
              'Additional Information (Optional)',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _additionalInfoController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Provide additional details about your report...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: ColorConstant.nookBlue,
                    width: 2,
                  ),
                ),
                filled: true,
                fillColor: Colors.grey[50],
              ),
            ),

            const SizedBox(height: 32),

            // Submit button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _isSubmitting ? null : _submitReport,
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorConstant.nookBlue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                ),
                child:
                    _isSubmitting
                        ? const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              ),
                            ),
                            SizedBox(width: 12),
                            Text('Submitting...'),
                          ],
                        )
                        : const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.flag),
                            SizedBox(width: 8),
                            Text(
                              'Submit Report',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
              ),
            ),
            SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildReasonCard(Map<String, dynamic> reason) {
    final isSelected = _selectedReason == reason['value'];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () {
          setState(() {
            _selectedReason = reason['value'];
          });
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color:
                isSelected
                    ? ColorConstant.nookBlue.withOpacity(0.1)
                    : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? ColorConstant.nookBlue : Colors.grey[300]!,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isSelected ? ColorConstant.nookBlue : Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  reason['icon'] as IconData,
                  color: isSelected ? Colors.white : Colors.grey[600],
                  size: 20,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      reason['label'] as String,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color:
                            isSelected ? ColorConstant.nookBlue : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      reason['description'] as String,
                      style: TextStyle(color: Colors.grey[600], fontSize: 14),
                    ),
                  ],
                ),
              ),
              if (isSelected)
                const Icon(
                  Icons.check_circle,
                  color: ColorConstant.nookBlue,
                  size: 24,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
