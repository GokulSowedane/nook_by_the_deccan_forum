import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/module/user_home/controller/user_nook_creation_controller.dart';

class UserNookCreationPage extends GetView<UserNookCreationController> {
  const UserNookCreationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Build your Nook",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(15, 20, 15, 100),
        child: SingleChildScrollView(
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 10),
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
                                    image: AssetImage(
                                      "assets/upload image.webp",
                                    ),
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
                const SizedBox(height: 10),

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
                const SizedBox(height: 50),
                Row(children: [Text("Please enter a name for your nook")]),
                const SizedBox(height: 20),
                TextFormField(
                  controller: controller.nookNameController,
                  inputFormatters: [LengthLimitingTextInputFormatter(50)],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter the name ';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: "Name of your nook",
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        width: 3,
                        color: Color.fromARGB(255, 205, 202, 202),
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        width: 3,
                        color: Color.fromARGB(255, 205, 202, 202),
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    border: OutlineInputBorder(
                      borderSide: const BorderSide(
                        width: 3,
                        color: Color.fromARGB(255, 205, 202, 202),
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(children: [Text("Please enter Description")]),
                const SizedBox(height: 20),
                TextFormField(
                  maxLength: 500,
                  maxLines: 6,
                  minLines: 5,
                  controller: controller.nookDescriptionController,

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter the description ';
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    hintText: "Say something about your nook",
                    filled: true,
                    fillColor: Colors.white,
                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        width: 3,
                        color: Color.fromARGB(255, 205, 202, 202),
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        width: 3,
                        color: Color.fromARGB(255, 205, 202, 202),
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    border: OutlineInputBorder(
                      borderSide: const BorderSide(
                        width: 3,
                        color: Color.fromARGB(255, 205, 202, 202),
                      ),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                ),

                const SizedBox(height: 60),
                Obx(
                  () => ElevatedButton(
                    onPressed:
                        controller.isNookCreating.value
                            ? null
                            : () async {
                              if (controller.formKey.currentState!.validate()) {
                                if (controller.selectedImage.value == null) {
                                  ScaffoldMessenger.of(
                                    // ignore: use_build_context_synchronously
                                    context,
                                  ).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        "Please upload an image for your Nook.",
                                      ),
                                    ),
                                  );

                                  return;
                                }
                                await controller.performBatchWrite();
                              }
                            },
                    style: TextButton.styleFrom(
                      minimumSize: const Size(200, 50),
                      maximumSize: const Size(200, 50),
                      backgroundColor: const Color(0xFF083AA9),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child:
                        controller.isNookCreating.value
                            ? const Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            )
                            : const Text("Create nook"),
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
