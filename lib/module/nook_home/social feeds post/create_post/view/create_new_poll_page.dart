import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';

import '../controller/poll_data_post_controller.dart';

class CreateNewPollPage extends StatelessWidget {
  CreateNewPollPage({super.key});

  final PollPostController pollController = Get.put(PollPostController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PollPostController>(
      builder: (_) {
        return Form(
          key: pollController.formKey,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  const Row(
                    children: [
                      Text(
                        "Your question",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: pollController.pollQuestionController,
                    maxLines: 4,
                    keyboardType: TextInputType.text,
                    textInputAction: TextInputAction.next,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Please enter a question.";
                      }
                      return null;
                    },
                    decoration: _inputDecoration("Enter your poll question"),
                  ),
                  const SizedBox(height: 20),
                  const Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                          "Your options",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  ...List.generate(
                    pollController.optionControllers.length,
                    (index) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: TextFormField(
                        controller: pollController.optionControllers[index],
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return "Option ${index + 1} cannot be empty.";
                          }
                          return null;
                        },
                        decoration: _inputDecoration("Option ${index + 1}"),
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      if (pollController.optionControllers.length < 4)
                        TextButton(
                          onPressed: pollController.addOptionField,
                          child: const Text("+ Add more options"),
                        ),
                      if (pollController.optionControllers.length > 2)
                        TextButton(
                          onPressed: () {
                            pollController.removeOptionField(
                              pollController.optionControllers.length - 1,
                            );
                          },
                          child: const Text("- Remove"),
                        ),
                    ],
                  ),

                  Obx(() {
                    return ElevatedButton.icon(
                      icon: const Icon(Icons.poll),
                      label:
                          pollController.isPosting.value
                              ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                              : const Text("Add Poll"),
                      onPressed:
                          pollController.isPosting.value
                              ? null
                              : () {
                                if (pollController.formKey.currentState!
                                    .validate()) {
                                  pollController.submitPoll(context);
                                }
                              },
                      style: TextButton.styleFrom(
                        backgroundColor: ColorConstant.nookBlue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      errorBorder: OutlineInputBorder(
        borderSide: const BorderSide(width: 2, color: Colors.red),
        borderRadius: BorderRadius.circular(10.0),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(width: 3, color: Color(0xFFf4f4f4)),
        borderRadius: BorderRadius.circular(10.0),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(width: 3, color: Color(0xFFf4f4f4)),
        borderRadius: BorderRadius.circular(10.0),
      ),
      border: OutlineInputBorder(
        borderSide: const BorderSide(width: 3, color: Color(0xFFf4f4f4)),
        borderRadius: BorderRadius.circular(10.0),
      ),
    );
  }
}
