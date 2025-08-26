import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';

class ReportPostPage extends StatefulWidget {
  final String postId; // Pass the post ID you want to report
  final String
  nookId; // Pass the nook ID if you're storing under a specific community

  const ReportPostPage({super.key, required this.postId, required this.nookId});

  @override
  State<ReportPostPage> createState() => _ReportPostPageState();
}

class _ReportPostPageState extends State<ReportPostPage> {
  final List<String> _reportReasons = [
    'Spam or misleading',
    'Hate speech or symbols',
    'Violence or dangerous organizations',
    'Harassment or bullying',
    'Nudity or sexual activity',
    'False information',
    'Other',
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
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(
        SnackBar(content: Text("Please choose a reason before submitting.")),
      );

      return;
    }

    setState(() => _isSubmitting = true);

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final reportData = {
      'userId': user.uid,
      'postId': widget.postId,
      'reason': _selectedReason,
      'additionalInfo': _additionalInfoController.text.trim(),
      'timestamp': FieldValue.serverTimestamp(),
      'status': 'pending',
      'reportedAt': FieldValue.serverTimestamp(),
    };

    await FirebaseFirestore.instance
        .collection('nook')
        .doc(widget.nookId)
        .collection('ReportedPosts')
        .add(reportData);

    setState(() => _isSubmitting = false);
    Get.back();
    ScaffoldMessenger.of(
      // ignore: use_build_context_synchronously
      context,
    ).showSnackBar(SnackBar(content: Text("Your report has been submitted.")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Report Post')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Text(
                'Why are you reporting this post?',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ..._reportReasons.map(
                (reason) => RadioListTile<String>(
                  title: Text(reason),
                  value: reason,
                  groupValue: _selectedReason,
                  onChanged: (value) {
                    setState(() => _selectedReason = value);
                  },
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _additionalInfoController,
                decoration: InputDecoration(
                  hintText: "Additional details (optional)",
                  filled: true,
                  fillColor: Colors.white,
                  errorBorder: OutlineInputBorder(
                    borderSide: const BorderSide(width: 2, color: Colors.red),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      width: 2,
                      color: Color(0xFFf4f4f4),
                    ),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      width: 2,
                      color: Color(0xFFf4f4f4),
                    ),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(
                      width: 2,
                      color: Color(0xFFf4f4f4),
                    ),
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                icon:
                    _isSubmitting
                        ? const CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        )
                        : const Icon(Icons.flag),
                label: Text(_isSubmitting ? 'Submitting...' : 'Submit Report'),
                onPressed: _isSubmitting ? null : _submitReport,
                style: TextButton.styleFrom(
                  elevation: 10,
                  minimumSize: const Size(200, 50),
                  maximumSize: const Size(200, 50),
                  backgroundColor: ColorConstant.nookBlue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
