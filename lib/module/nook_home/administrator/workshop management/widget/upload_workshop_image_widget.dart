import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/controller/create_workshop_controller.dart';

class UploadWorkshopImageWidget extends StatelessWidget {
  const UploadWorkshopImageWidget({super.key});

  Future<void> _pickAndAddImage(BuildContext context) async {
    final ImagePicker picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      final file = File(pickedFile.path);
      final controller = Get.find<CreateWorkshopController>();
      controller.addGalleryImage(file);
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _pickAndAddImage(context),
      child: DottedBorder(
        options: RectDottedBorderOptions(
          color: Colors.grey,
          strokeWidth: 1,
          dashPattern: const [7, 7],
          padding: const EdgeInsets.all(6),
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          child: Container(
            height: 100,
            width: 100,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/upload image.webp"),
                fit: BoxFit.cover,
              ),
            ),
            child: const Center(child: SizedBox()),
          ),
        ),
      ),
    );
  }
}
