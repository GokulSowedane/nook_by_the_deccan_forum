import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/controller/create_workshop_controller.dart'
    show CreateWorkshopController;
import 'package:nook_by_the_deccan_forum/module/nook_home/administrator/workshop%20management/widget/upload_workshop_image_widget.dart';

class WorkshopGalleryGridView extends StatelessWidget {
  const WorkshopGalleryGridView({super.key});

  @override
  Widget build(BuildContext context) {
    final CreateWorkshopController controller =
        Get.find<CreateWorkshopController>();
    return Obx(
      () => GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 1.0,
          crossAxisSpacing: 10.0,
          mainAxisSpacing: 10.0,
        ),
        itemCount:
            controller.galleryImages.length < 6
                ? controller.galleryImages.length + 1
                : 6,
        itemBuilder: (context, index) {
          if (index < controller.galleryImages.length) {
            final image = controller.galleryImages[index];
            return Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    image,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 4,
                  right: 4,
                  child: GestureDetector(
                    onTap: () => controller.removeGalleryImageAt(index),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            );
          } else {
            // Add image button
            return UploadWorkshopImageWidget();
          }
        },
      ),
    );
  }
}
