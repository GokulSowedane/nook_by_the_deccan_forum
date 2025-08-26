// views/user_mobile_number_form_page.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/widgets/onboarding_progress_indicator.dart';
import 'package:nook_by_the_deccan_forum/module/user_on_boarding/mobile_number_form/controller/user_mobile_number_form_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user_on_boarding/mobile_number_form/widgets/no_lead_zero_input_formatter.dart';

class UserMobileNumberFormPage extends GetView<UserMobileNumberFormController> {
  const UserMobileNumberFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Form(
          key: controller.formKey,
          child: Column(
            children: [
              const SizedBox(height: 10),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: SizedBox(
                      height: 100,
                      width: 100,
                      child: Image(
                        image: AssetImage(
                          'assets/nook_by_the_deccan_forum.png',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Progress indicator
              OnboardingProgressIndicator(
                currentStep: 2,
                totalSteps: 3,
                subtitle:
                    "Almost there! We're almost ready to welcome you to the community.",
              ),
              const SizedBox(height: 20),
              Image(
                width: size.width * 0.8,
                fit: BoxFit.fitWidth,
                image: const AssetImage('assets/selfie.png'),
              ),
              const SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
                child: Text(
                  "What's your phone number?",
                  textAlign: TextAlign.left,
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 40),
              Row(
                children: [
                  SizedBox(width: size.width * 0.02),
                  SizedBox(
                    width: size.width * 0.3,
                    child: TextFormField(
                      initialValue: '+44',
                      readOnly: true,
                      decoration: InputDecoration(
                        hintText: "+44",
                        filled: true,
                        fillColor: Colors.white,
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(width: 3, color: Colors.blue),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 3,
                            color: Color(0xFFf4f4f4),
                          ),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 3,
                            color: Color(0xFFf4f4f4),
                          ),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 3,
                            color: Color(0xFFf4f4f4),
                          ),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: size.width * 0.02),
                  SizedBox(
                    width: size.width * 0.6,
                    child: TextFormField(
                      controller: controller.phoneNumber,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                      inputFormatters: <TextInputFormatter>[
                        NoLeadingZeroInputFormatter(),
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please enter a phone number";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(width: 3, color: Colors.blue),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 3,
                            color: Color(0xFFf4f4f4),
                          ),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 3,
                            color: Color(0xFFf4f4f4),
                          ),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 3,
                            color: Color(0xFFf4f4f4),
                          ),
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              FloatingActionButton(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
                backgroundColor: Color(0xFF0c3cac),
                onPressed: controller.submitPhoneNumber,
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: 20,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
