import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/core/constants/style.dart';
import 'package:nook_by_the_deccan_forum/data/models/ask_for_help/ask_for_support_model.dart';

import '../../../../../../module/user/controller/user_profile_controller.dart';
import '../controller/ask_for_professional_support_controller.dart';

class CreateNewSupportRequestPage extends StatefulWidget {
  const CreateNewSupportRequestPage({super.key});

  @override
  State<CreateNewSupportRequestPage> createState() =>
      _CreateNewSupportRequestPageState();
}

class _CreateNewSupportRequestPageState
    extends State<CreateNewSupportRequestPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _postContentController = TextEditingController();

  String? _selectedSupportType;
  String? _selectedProfessionalType;

  final List<String> _supportTypes = [
    'Emotional',
    'Financial',
    'Medical',
    'Legal',
    'Educational',
    'Career Guidance',
    'Relationship',
    'Addiction',
    'Parenting',
    'Housing',
    'Disability',
    'Domestic Violence',
    'Grief',
    'LGBTQ+',
    'Other',
  ];

  final List<String> _professionalTypes = [
    'Therapist',
    'Lawyer',
    'Doctor',
    'Counselor',
    'Psychiatrist',
    'Social Worker',
    'Financial Advisor',
    'Career Coach',
    'Relationship Coach',
    'Rehabilitation Specialist',
    'Mediator',
    'Teacher',
    'Mentor',
    'Other',
  ];

  @override
  void dispose() {
    _postContentController.dispose();
    super.dispose();
  }

  void _submitForm() async {
    if (!_formKey.currentState!.validate()) return;
    final AskForProfessionalSupportController supportController =
        Get.find<AskForProfessionalSupportController>();
    final userController = Get.find<UserProfileController>();
    final user = userController.userProfile.value;
    final nook = supportController.nookModel;
    if (user == null || nook == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('User or Nook not found.')));
      return;
    }
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(child: CircularProgressIndicator()),
      );
      final model = AskForSupportModel(
        adminRejectionMessage: '',
        id: '',
        userId: user.userUID ?? '',
        userimageURL: user.userImageURL ?? '',
        userName: '${user.firstName ?? ''} ${user.lastName ?? ''}',
        userEmail: user.emailId ?? '',
        userMobile: user.phoneNumber ?? '',
        userFcmToken: user.fcmToken ?? '',
        postContent: _postContentController.text.trim(),
        typeOfSuppport: _selectedSupportType ?? '',
        typeOfProfessionalNeeded: _selectedProfessionalType ?? '',
        adminApprovalStatus: 'pending',
        chatStatus: 'open',
        createdAt: DateTime.now(),
        assinedProfessionalId: null,
        assinedProfessionalStatus: null,
        assinedProfessionalImageURL: null,
        assinedProfessionalemail: null,
        assinedProfessionalphone: null,
        assinedProfessionalFcmToken: null,
        professionalRatingDocID: null,
        professionalRatingDateTime: null,
        professionalRating: null,
        professionalReview: null,
        professionalReviewComment: null,
      );
      await supportController.uploadSupportRequest(model);
      Navigator.of(context).pop(); // Close loading dialog
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Support request submitted!')),
      );
      Get.back(); // Go back to previous page
    } catch (e) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to submit: $e')));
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

  @override
  Widget build(BuildContext context) {
    final userController = Get.put(UserProfileController());
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text('Create Professional Support Request'),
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
                  'Support Details',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4F8FFF),
                  ),
                ),
                const SizedBox(height: 16),
                DropdownSearch<String>(
                  items: _supportTypes,
                  selectedItem: _selectedSupportType,
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: inputDecorationStyle(
                      hintText: "Type of support",
                    ),
                  ),
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: inputDecorationStyle(
                        hintText: "Search support type...",
                      ),
                    ),
                  ),
                  onChanged:
                      (value) => setState(() => _selectedSupportType = value),
                  validator:
                      (value) =>
                          value == null || value.isEmpty
                              ? 'Please select a support type'
                              : null,
                  dropdownButtonProps: const DropdownButtonProps(
                    icon: Icon(Icons.arrow_drop_down),
                  ),
                ),
                const SizedBox(height: 16),
                DropdownSearch<String>(
                  items: _professionalTypes,
                  selectedItem: _selectedProfessionalType,
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: inputDecorationStyle(
                      hintText: "Type of professional needed",
                    ),
                  ),
                  popupProps: PopupProps.menu(
                    showSearchBox: true,
                    searchFieldProps: TextFieldProps(
                      decoration: inputDecorationStyle(
                        hintText: "Search professional...",
                      ),
                    ),
                  ),
                  onChanged:
                      (value) =>
                          setState(() => _selectedProfessionalType = value),
                  validator:
                      (value) =>
                          value == null || value.isEmpty
                              ? 'Please select a professional type'
                              : null,
                  dropdownButtonProps: const DropdownButtonProps(
                    icon: Icon(Icons.arrow_drop_down),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _postContentController,
                  maxLines: 5,
                  decoration: inputDecorationStyle(
                    hintText: "Discribe your issue",
                  ),
                  validator:
                      (value) =>
                          value == null || value.trim().isEmpty
                              ? 'Please enter a description'
                              : null,
                ),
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
                    onPressed: _submitForm,
                    icon: const Icon(Icons.send, color: Colors.white),
                    label: const Text(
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
