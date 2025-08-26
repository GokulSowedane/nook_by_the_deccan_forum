import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';

import '../controller/text_post_upload_controller.dart';

class CreateTextPostPage extends StatefulWidget {
  const CreateTextPostPage({super.key});

  @override
  State<CreateTextPostPage> createState() => _CreateTextPostPageState();
}

class _CreateTextPostPageState extends State<CreateTextPostPage> {
  TextEditingController textController = TextEditingController();
  final textPostController = Get.put(TextPostUploadController());
  String text = '';
  @override
  Widget build(BuildContext context) {
    return Form(
      key: textPostController.formKey,
      child: Column(
        children: [
          TextFormField(
            onChanged: (value) {
              setState(() {
                text = value;
              });
            },
            controller: textPostController.textController,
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
                borderSide: BorderSide(width: 3, color: Color(0xFFf4f4f4)),
                borderRadius: BorderRadius.circular(10.0),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(width: 3, color: Color(0xFFf4f4f4)),
                borderRadius: BorderRadius.circular(10.0),
              ),
              border: OutlineInputBorder(
                borderSide: BorderSide(width: 3, color: Color(0xFFf4f4f4)),
                borderRadius: BorderRadius.circular(10.0),
              ),
            ),
          ),
          SizedBox(height: 20),
          text.isEmpty
              ? SizedBox(height: 50)
              : ElevatedButton.icon(
                icon: Icon(Icons.upload),
                onPressed: () async {
                  if (textPostController.formKey.currentState!.validate()) {
                    await textPostController.uploadTextPost(context);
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
    );
  }
}
