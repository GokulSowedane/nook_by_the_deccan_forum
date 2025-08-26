import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nook_by_the_deccan_forum/core/constants/colors.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/social%20feeds%20post/create_post/controller/image_post_controller.dart';

class CreateImagePostPage extends StatefulWidget {
  const CreateImagePostPage({super.key});

  @override
  State<CreateImagePostPage> createState() => _CreateImagePostPageState();
}

class _CreateImagePostPageState extends State<CreateImagePostPage> {
  File? selectedImage;
  TextEditingController textController = TextEditingController();
  ImagePostController controller = Get.put(ImagePostController());
  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        selectedImage = File(picked.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DottedBorder(
          options: RectDottedBorderOptions(
            color: Colors.grey,
            strokeWidth: 1,
            dashPattern: const [7, 7],

            padding: const EdgeInsets.all(6),
          ),

          child: ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(12)),
            child:
                selectedImage == null
                    ? Container(
                      height: MediaQuery.of(context).size.height * 0.3,
                      width: MediaQuery.of(context).size.width * 0.7,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage("assets/upload image.webp"),
                          fit: BoxFit.cover,
                          scale: 0.5,
                        ),
                      ),
                    )
                    : Container(
                      height: MediaQuery.of(context).size.height * 0.3,
                      width: MediaQuery.of(context).size.width * 0.7,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: FileImage(File(selectedImage!.path)),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: ElevatedButton.icon(
            style: TextButton.styleFrom(
              elevation: 10,
              // minimumSize: const Size(200, 50),
              // maximumSize: const Size(200, 50),
              backgroundColor: ColorConstant.nookBlue,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            icon: Icon(Icons.camera_alt),
            onPressed: pickImage,
            label: Text(selectedImage != null ? "Change image" : "Pick Image"),
          ),
        ),

        TextFormField(
          controller: textController,
          maxLines: 4,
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
        SizedBox(height: 100),
        selectedImage?.path == null
            ? SizedBox(height: 50)
            : ElevatedButton.icon(
              icon: Icon(Icons.upload),
              onPressed: () async {
                await controller.uploadImage(
                  context: context,
                  imageFile: selectedImage!,
                  contentText: textController.text.trim(),
                );
              },
              style: TextButton.styleFrom(
                backgroundColor: ColorConstant.nookBlue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              label: Text("Upload Image"),
            ),
      ],
    );
  }
}
