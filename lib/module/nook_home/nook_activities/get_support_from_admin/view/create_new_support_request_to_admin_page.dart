// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/core/constants/style.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/get_support_from_admin/controller/get_support_from_admin_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

class CreateNewSupportRequestToAdminPage extends StatefulWidget {
  const CreateNewSupportRequestToAdminPage({super.key});

  @override
  State<CreateNewSupportRequestToAdminPage> createState() =>
      _CreateNewSupportRequestToAdminPageState();
}

class _CreateNewSupportRequestToAdminPageState
    extends State<CreateNewSupportRequestToAdminPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _messageController = TextEditingController();
  final List<File> _attachments = [];
  bool _isSubmitting = false;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _pickAttachment() async {
    final picker = ImagePicker();
    final picked = await picker.pickMultiImage();
    if (picked.isNotEmpty) {
      setState(() {
        _attachments.addAll(picked.map((x) => File(x.path)));
      });
    }
  }

  void _removeAttachment(int index) {
    setState(() {
      _attachments.removeAt(index);
    });
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSubmitting = true);
    final userController = Get.find<UserProfileController>();
    final nookController = Get.find<NookDataHomeController>();
    final adminController = Get.find<GetSupportFromAdminController>();
    final user = userController.userProfile.value;
    final nook = adminController.currentNook;

    final UserProfileModel? adminModel = await userController
        .loadSelectedUserProfile(
          uid: nookController.nookModel.value?.createdBy ?? '',
        );

    if (user == null || nook == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('User or Nook not found.')));
      setState(() => _isSubmitting = false);
      return;
    }
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(child: CircularProgressIndicator()),
      );
      await adminController.submitSupportRequest(
        user: user,
        adminModel: adminModel!,
        message: _messageController.text.trim(),
        attachments: _attachments,
        createdAt: DateTime.now(),
        onSuccess: () {
          Navigator.of(context).pop(); // Close loading dialog
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Support request submitted!')),
          );
          Get.close(1);
        },
        onError: (e) {
          Navigator.of(context).pop();
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Failed to submit: $e')));
        },
      );
    } finally {
      setState(() => _isSubmitting = false);
    }
  }

  Widget _buildUserHeader(UserProfileController userController) {
    final user = userController.userProfile.value;
    if (user == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      margin: const EdgeInsets.only(bottom: 24),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [ColorConstant.nookBlue, Color.fromARGB(255, 38, 18, 167)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 32,
              backgroundImage:
                  (user.userImageURL != null && user.userImageURL!.isNotEmpty)
                      ? NetworkImage(user.userImageURL!)
                      : null,
              backgroundColor: Colors.white,
              child:
                  (user.userImageURL == null || user.userImageURL!.isEmpty)
                      ? const Icon(
                        Icons.person,
                        size: 32,
                        color: Colors.blueGrey,
                      )
                      : null,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${user.firstName ?? ''} ${user.lastName ?? ''}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user.profession ?? '-',
                    style: const TextStyle(fontSize: 15, color: Colors.white70),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    user.emailId ?? '-',
                    style: const TextStyle(fontSize: 13, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAttachmentPreview() {
    if (_attachments.isEmpty) return const SizedBox();
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: List.generate(_attachments.length, (i) {
        return Stack(
          alignment: Alignment.topRight,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.file(
                _attachments[i],
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            GestureDetector(
              onTap: () => _removeAttachment(i),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.close, color: Colors.white, size: 18),
              ),
            ),
          ],
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final userController = Get.put(UserProfileController());
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text('Contact Admin'),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        titleTextStyle: const TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      body: Obx(
        () => SingleChildScrollView(
          padding: const EdgeInsets.all(18.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildUserHeader(userController),
                const Text(
                  'Describe your issue for the admin',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4F8FFF),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _messageController,
                  maxLines: 6,
                  decoration: inputDecorationStyle(
                    hintText: "Type your message for the admin...",
                  ),
                  validator:
                      (value) =>
                          value == null || value.trim().isEmpty
                              ? 'Please enter a message'
                              : null,
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorConstant.frenchSkyBlue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: _pickAttachment,
                      icon: const Icon(Icons.attach_file),
                      label: const Text('Add Attachment'),
                    ),
                    const SizedBox(width: 12),
                    if (_attachments.isNotEmpty)
                      Text(
                        '${_attachments.length} file(s) attached',
                        style: const TextStyle(color: Colors.black54),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                _buildAttachmentPreview(),
                const SizedBox(height: 28),
                SizedBox(
                  height: 52,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorConstant.nookBlue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 2,
                    ),
                    onPressed: _isSubmitting ? null : _submitForm,
                    icon: const Icon(Icons.send, color: Colors.white),
                    label:
                        _isSubmitting
                            ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                            : const Text(
                              'Submit Request',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
