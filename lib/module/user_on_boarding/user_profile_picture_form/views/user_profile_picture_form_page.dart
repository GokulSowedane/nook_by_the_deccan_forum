// 1. Controller - image_upload_controller.dart
import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/core/widgets/onboarding_progress_indicator.dart';
import 'package:nook_by_the_deccan_forum/module/user_on_boarding/user_profile_picture_form/controller/user_profile_picture_form_controller.dart';

class UserProfilePictureFormPage extends StatelessWidget {
  const UserProfilePictureFormPage({super.key});

  // Get controller instance once, outside build method
  UserProfilePictureFormController get controller =>
      Get.find<UserProfilePictureFormController>();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            const SizedBox(height: 10),

            // Logo section
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: SizedBox(
                    height: 100,
                    width: 100,
                    child: Image.asset('assets/nook_by_the_deccan_forum.png'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
            // Progress indicator
            OnboardingProgressIndicator(
              currentStep: 3,
              totalSteps: 3,
              subtitle: "Final step! Let's put a face to your amazing profile.",
            ),
            const SizedBox(height: 20),

            // Selfie illustration
            SizedBox(
              height: 200,
              width: 200,
              child: Image.asset(
                'assets/selfie.png',
                width: size.width,
                fit: BoxFit.fitWidth,
              ),
            ),

            // Title
            const Padding(
              padding: EdgeInsets.fromLTRB(8, 0, 8, 0),
              child: Text(
                "Upload a picture",
                textAlign: TextAlign.left,
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 20),
            const Text("Make a great first impression"),
            const SizedBox(height: 20),

            // Image upload container
            Obx(
              () => DottedBorder(
                options: RectDottedBorderOptions(
                  color: Colors.grey,
                  strokeWidth: 1,
                  dashPattern: const [7, 7],

                  padding: const EdgeInsets.all(6),
                ),

                child: ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(12)),
                  child:
                      controller.selectedImage.value == null
                          ? Container(
                            height: 120,
                            width: 120,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage("assets/upload image.webp"),
                                fit: BoxFit.cover,
                              ),
                            ),
                          )
                          : Container(
                            height: 120,
                            width: 120,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: FileImage(
                                  File(controller.selectedImage.value!),
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Upload button
            Obx(
              () => ElevatedButton(
                onPressed:
                    controller.isImageUploadingToFirebase.value
                        ? null
                        : controller.uploadImageFromLocalStorage,
                style: TextButton.styleFrom(
                  minimumSize: const Size(150, 50),
                  maximumSize: const Size(150, 50),
                  backgroundColor: ColorConstant.nookBlue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  controller.isImageUploadedLocally.value
                      ? "Change photo"
                      : "Upload photo",
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Proceed button
            Obx(
              () => FloatingActionButton(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
                backgroundColor: const Color(0xFF0c3cac),
                onPressed: controller.onProceedPressed,
                child:
                    controller.isImageUploadingToFirebase.value
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Icon(
                          Icons.arrow_forward_ios,
                          size: 20,
                          color: Colors.white,
                        ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
