// views/user_name_form_page.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/widgets/onboarding_progress_indicator.dart';
import 'package:nook_by_the_deccan_forum/module/user_on_boarding/user_name_form/controller/user_name_controller.dart';

class UserNameFormPage extends GetView<UserNameController> {
  const UserNameFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Safety check to ensure controller is available
    if (!Get.isRegistered<UserNameController>()) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Form(
            key: controller.formKey,
            child: Column(
              children: [
                const SizedBox(height: 40),
                Row(
                  children: [
                    SizedBox(
                      height: 100,
                      width: 100,
                      child: Image(
                        image: AssetImage(
                          'assets/nook_by_the_deccan_forum.png',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Progress indicator
                OnboardingProgressIndicator(
                  currentStep: 1,
                  totalSteps: 3,
                  subtitle:
                      "Let's get to know you better! Just 3 quick steps to join our amazing community.",
                ),
                const SizedBox(height: 20),
                Image(
                  width: size.width * 0.5,
                  fit: BoxFit.fitWidth,
                  image: const AssetImage('assets/running.png'),
                ),
                const SizedBox(height: 20),
                const Row(
                  children: [
                    Text(
                      "What's your name?",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                const Row(
                  children: [
                    Text(
                      "First Name *",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.normal,
                        color: Color(0xFF595961),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: controller.firstName,
                  textInputAction: TextInputAction.next,
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^[A-Za-z0-9 ]*$'),
                    ),
                    LengthLimitingTextInputFormatter(22),
                  ],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter First name';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Color.fromARGB(255, 205, 202, 202),
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Color.fromARGB(255, 205, 202, 202),
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Color.fromARGB(255, 205, 202, 202),
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Row(
                  children: [
                    Text(
                      "Last Name",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.normal,
                        color: Color(0xFF595961),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: controller.lastName,
                  textInputAction: TextInputAction.next,
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^[A-Za-z0-9 ]*$'),
                    ),
                    LengthLimitingTextInputFormatter(22),
                  ],
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Color.fromARGB(255, 205, 202, 202),
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Color.fromARGB(255, 205, 202, 202),
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Color.fromARGB(255, 205, 202, 202),
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Last name is optional. You can choose who you want to share your last name with.",
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w300),
                ),
                const SizedBox(height: 40),
                Obx(
                  () => FloatingActionButton(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                    backgroundColor: const Color(0xFF0c3cac),
                    onPressed:
                        controller.isLoading.value
                            ? null
                            : () {
                              // Add safety check before calling submitName
                              if (Get.isRegistered<UserNameController>()) {
                                controller.submitName();
                              }
                            },
                    child:
                        controller.isLoading.value
                            ? const Center(child: CircularProgressIndicator())
                            : const Icon(
                              Icons.arrow_forward_ios,
                              size: 20,
                              color: Colors.white,
                            ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
