import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/social%20feeds%20post/create_post/controller/text_post_upload_controller.dart';

import '../../../../../data/models/nook_home/socal_feeds_post_model.dart';

// ignore: must_be_immutable
class EditTextPostPage extends StatefulWidget {
  SocialFeedsPostModel socialFeedsPostModel;
  EditTextPostPage({super.key, required this.socialFeedsPostModel});

  @override
  State<EditTextPostPage> createState() => _EditTextPostPageState();
}

class _EditTextPostPageState extends State<EditTextPostPage> {
  final textPostController = Get.put(TextPostUploadController());
  late TextEditingController controller;
  String text = "";
  @override
  void initState() {
    controller = TextEditingController(
      text: widget.socialFeedsPostModel.content,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit post"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Form(
                key: textPostController.formKey,
                child: Column(
                  children: [
                    TextFormField(
                      onChanged: (value) {
                        setState(() {
                          text = value;
                        });
                      },
                      controller: controller,
                      maxLines: 22,
                      keyboardType: TextInputType.text,
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if (value == null || value.isEmpty) {}
                        return null;
                      },
                      decoration: InputDecoration(
                        hintText: "Share your thoughts...",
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
                    SizedBox(height: 20),
                    ElevatedButton.icon(
                      icon: Icon(Icons.upload),
                      onPressed: () async {
                        if (textPostController.formKey.currentState!
                            .validate()) {
                          await textPostController.updateTextPost(
                            context,
                            widget.socialFeedsPostModel.id,
                            controller,
                          );
                        }
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: ColorConstant.nookBlue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      label: Text("Upload"),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
