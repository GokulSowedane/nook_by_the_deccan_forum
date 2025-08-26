import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/industry_professionals/constants/style.dart';

import '../controller/create_professional_account_controller.dart';

class CreateProfessionalAccountPage extends StatefulWidget {
  const CreateProfessionalAccountPage({super.key});

  @override
  State<CreateProfessionalAccountPage> createState() =>
      _CreateProfessionalAccountPageState();
}

class _CreateProfessionalAccountPageState
    extends State<CreateProfessionalAccountPage> {
  final _formKey = GlobalKey<FormState>();
  final _controller = Get.put(CreateProfessionalAccountController());

  Widget _buildCertificatesList() {
    return Obx(() {
      if (_controller.certificateUrls.isEmpty) {
        return Container(
          height: 120,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[300]!, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.upload_file_rounded,
                size: 40,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 8),
              Text(
                'No certificates uploaded yet',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Tap the upload button to add certificates',
                style: TextStyle(color: Colors.grey[400], fontSize: 12),
              ),
            ],
          ),
        );
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.verified_rounded, size: 20, color: Colors.blue),
              const SizedBox(width: 8),
              const Text(
                'Uploaded Certificates',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              Text(
                '${_controller.certificateUrls.length} files',
                style: TextStyle(color: Colors.grey[600], fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _controller.certificateUrls.length,
            itemBuilder: (context, index) {
              final url = _controller.certificateUrls[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.15),
                      spreadRadius: 2,
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    InkWell(
                      onTap: () {
                        Get.dialog(
                          Dialog(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                AppBar(
                                  title: Text(
                                    'Certificate ${index + 1}',
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                  centerTitle: true,
                                  leading: IconButton(
                                    icon: const Icon(Icons.close),
                                    onPressed: () => Get.back(),
                                  ),
                                  shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(12),
                                    ),
                                  ),
                                ),
                                Container(
                                  constraints: BoxConstraints(
                                    maxHeight:
                                        MediaQuery.of(context).size.height *
                                        0.7,
                                  ),
                                  child: InteractiveViewer(
                                    child: CachedNetworkImage(
                                      imageUrl: url,
                                      fit: BoxFit.contain,
                                      placeholder:
                                          (context, url) => const Center(
                                            child: CircularProgressIndicator(),
                                          ),
                                      errorWidget:
                                          (context, url, error) => Center(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(
                                                  Icons.error_outline,
                                                  color: Colors.red[300],
                                                  size: 48,
                                                ),
                                                const SizedBox(height: 8),
                                                const Text(
                                                  'Failed to load image',
                                                ),
                                              ],
                                            ),
                                          ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      child: Container(
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.grey[200]!,
                            width: 1,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Stack(
                            children: [
                              CachedNetworkImage(
                                imageUrl: url,
                                width: double.infinity,
                                height: 200,
                                fit: BoxFit.cover,
                                placeholder:
                                    (context, url) => Container(
                                      color: Colors.grey[100],
                                      child: const Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                    ),
                                errorWidget:
                                    (context, url, error) => Container(
                                      color: Colors.grey[100],
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.error_outline,
                                            color: Colors.red[300],
                                            size: 48,
                                          ),
                                          const SizedBox(height: 8),
                                          const Text('Failed to load image'),
                                        ],
                                      ),
                                    ),
                              ),
                              Positioned.fill(
                                child: Container(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.bottomCenter,
                                      end: Alignment.topCenter,
                                      colors: [
                                        Colors.black.withOpacity(0.6),
                                        Colors.transparent,
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 12,
                                left: 12,
                                child: Text(
                                  'Certificate ${index + 1}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    shadows: [
                                      Shadow(
                                        offset: Offset(0, 1),
                                        blurRadius: 3,
                                        color: Colors.black38,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.9),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  spreadRadius: 1,
                                  blurRadius: 3,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                            ),
                            child: IconButton(
                              icon: const Icon(
                                Icons.fullscreen,
                                color: Colors.black87,
                                size: 20,
                              ),
                              onPressed: () {
                                // Show full screen
                                Get.dialog(
                                  Dialog.fullscreen(
                                    child: Stack(
                                      children: [
                                        InteractiveViewer(
                                          child: CachedNetworkImage(
                                            imageUrl: url,
                                            fit: BoxFit.contain,
                                            placeholder:
                                                (context, url) => const Center(
                                                  child:
                                                      CircularProgressIndicator(),
                                                ),
                                            errorWidget:
                                                (context, url, error) =>
                                                    const Center(
                                                      child: Icon(Icons.error),
                                                    ),
                                          ),
                                        ),
                                        Positioned(
                                          top: 40,
                                          right: 16,
                                          child: IconButton(
                                            icon: const Icon(
                                              Icons.close,
                                              color: Colors.white,
                                              size: 30,
                                            ),
                                            onPressed: () => Get.back(),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.9),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  spreadRadius: 1,
                                  blurRadius: 3,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                            ),
                            child: IconButton(
                              icon: Icon(
                                Icons.delete_outline,
                                color: Colors.red[400],
                                size: 20,
                              ),
                              onPressed:
                                  () => _controller.removeCertificate(index),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Professional Account')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Full Name
              TextFormField(
                controller: _controller.fullNameController,
                decoration: inputDecorationProfessional(
                  hintText: "eg: John Doe",
                  isEnabled: false,
                  labelText: "Full name",
                ),
              ),
              const SizedBox(height: 16),

              // Email
              TextFormField(
                controller: _controller.emailController,
                decoration: inputDecorationProfessional(
                  hintText: "eg: john@example.com",
                  isEnabled: false,
                  labelText: "Email address",
                ),
              ),
              const SizedBox(height: 16),

              // Phone
              TextFormField(
                controller: _controller.phoneController,
                decoration: inputDecorationProfessional(
                  hintText: "eg: +91 9094567890",
                  isEnabled: false,
                  labelText: "Phone number",
                ),
              ),
              const SizedBox(height: 16),

              // Profession/Title
              TextFormField(
                controller: _controller.professionController,
                decoration: inputDecorationProfessional(
                  hintText: "e.g. Senior Software Engineer",
                  isEnabled: true,
                  labelText: "Profession/Title",
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your profession';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Experience
              TextFormField(
                controller: _controller.experienceController,
                decoration: inputDecorationProfessional(
                  hintText: "e.g. 5",
                  isEnabled: true,
                  labelText: "Years of Experience",
                ),
                keyboardType: TextInputType.number,
                // decoration: const InputDecoration(
                //   labelText: 'Years of Experience',
                //   border: OutlineInputBorder(),
                //   hintText: 'e.g. 5 years in software development',
                // ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your experience';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Company
              TextFormField(
                controller: _controller.companyController,
                decoration: inputDecorationProfessional(
                  hintText: "Current or most recent company",
                  isEnabled: true,
                  labelText: "Company/Organization",
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your company name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Designation
              TextFormField(
                controller: _controller.designationController,
                decoration: inputDecorationProfessional(
                  hintText: "e.g. Senior Manager, Team Lead",
                  isEnabled: true,
                  labelText: "Designation",
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your designation';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Hourly Rate
              TextFormField(
                controller: _controller.hourlyRateController,
                decoration: inputDecorationProfessional(
                  hintText: "e.g. 50.00",
                  isEnabled: true,
                  labelText: "Hourly Rate (€)",
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your hourly rate';
                  }
                  final rate = double.tryParse(value);
                  if (rate == null || rate <= 0) {
                    return 'Please enter a valid hourly rate';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Professional Bio
              TextFormField(
                controller: _controller.bioController,
                decoration: inputDecorationProfessional(
                  hintText:
                      "Tell us about your professional journey and expertise",
                  isEnabled: true,
                  labelText: "Professional Bio",
                ),
                // decoration: const InputDecoration(
                //   labelText: 'Professional Bio',
                //   border: OutlineInputBorder(),
                //   hintText:
                //       'Tell us about your professional journey and expertise',
                //   alignLabelWithHint: true,
                // ),
                maxLines: 4,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your professional bio';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Certificates Section
              Container(
                margin: const EdgeInsets.only(top: 24),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.withOpacity(0.1)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.blue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.file_copy_rounded,
                            color: Colors.blue,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Professional Certificates',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Upload your certificates and qualifications',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Upload Certificate Button
                    Obx(
                      () => Center(
                        child: ElevatedButton.icon(
                          onPressed:
                              _controller.isUploading.value
                                  ? null
                                  : _controller.pickAndUploadCertificate,
                          icon:
                              _controller.isUploading.value
                                  ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                  : const Icon(Icons.upload_file),
                          label: Text(
                            _controller.isUploading.value
                                ? 'Uploading...'
                                : 'Upload Certificate',
                          ),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              vertical: 12,
                              horizontal: 10,
                            ),
                            backgroundColor: ColorConstant.nookBlue,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Certificates List
                    _buildCertificatesList(),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Submit Button
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _controller.updateProfessionalProfile();
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: ColorConstant.nookBlue,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Create Professional Account',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
