import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_home/socal_feeds_post_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/view/nook_bottom_navigation_bar.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

class TextPostUploadController extends GetxController {
  final TextEditingController textController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  RxBool isUploading = false.obs;

  late final NookDataHomeController nookDataController;
  late final UserProfileController userProfileController;

  @override
  void onInit() {
    nookDataController = Get.find<NookDataHomeController>();
    userProfileController = Get.find<UserProfileController>();
    super.onInit();
  }

  Future<void> uploadTextPost(BuildContext context) async {
    final content = textController.text.trim();
    final nookID = nookDataController.nookModel.value?.docID;
    final user = userProfileController.userProfile.value;

    if (content.isEmpty || nookID == null || user == null) {
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(
        SnackBar(
          content: Text("Please enter text and make sure user is logged in"),
        ),
      );

      return;
    }

    try {
      isUploading.value = true;

      // 🟢 Show loading dialog (non-dismissible)
      Get.dialog(
        Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      final postId =
          FirebaseFirestore.instance
              .collection("nook")
              .doc(nookID)
              .collection("Social Feeds Post")
              .doc()
              .id;

      final post = SocialFeedsPostModel(
        id: postId,
        userId: user.userUID!,
        username: "${user.firstName ?? ''} ${user.lastName ?? ''}".trim(),
        userImage:
            user.userImageURL ??
            "https://via.placeholder.com/150", // Default placeholder image
        content: content,
        type: PostType.text,
        createdAt: Timestamp.now(),
      );

      await FirebaseFirestore.instance
          .collection("nook")
          .doc(nookID)
          .collection("Social Feeds Post")
          .doc(postId)
          .set(post.toMap());

      // 🟢 Close dialog
      if (Get.isDialogOpen!) Get.back();

      // ✅ Navigate back to previous screen
      Get.off(() => NookBottomNavigationBar(), arguments: {"nookId": nookID});
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(SnackBar(content: Text("Text post uploaded")));
    } catch (e) {
      if (Get.isDialogOpen!) Get.back();
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(
        SnackBar(content: Text("Failed to upload post: ${e.toString()}")),
      );
    } finally {
      isUploading.value = false;
    }
  }

  Future<void> updateTextPost(
    BuildContext context,
    String docID,
    TextEditingController controller,
  ) async {
    final nookID = nookDataController.nookModel.value?.docID;
    final user = userProfileController.userProfile.value;

    if (controller.text.isEmpty || nookID == null || user == null) {
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(
        SnackBar(
          content: Text("Please enter text and make sure user is logged in"),
        ),
      );

      return;
    }

    try {
      isUploading.value = true;

      // 🟢 Show loading dialog (non-dismissible)
      Get.dialog(
        Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      await FirebaseFirestore.instance
          .collection("nook")
          .doc(nookID)
          .collection("Social Feeds Post")
          .doc(docID)
          .update({"content": controller.text});

      // 🟢 Close dialog
      if (Get.isDialogOpen!) Get.back();

      // ✅ Navigate back to previous screen
      Get.off(() => NookBottomNavigationBar(), arguments: {"nookId": nookID});
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(SnackBar(content: Text("Updated post sucessfully")));
    } catch (e) {
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(
        SnackBar(content: Text("Failed to upload post: ${e.toString()}")),
      );
    } finally {
      isUploading.value = false;
    }
  }

  @override
  void onClose() {
    textController.dispose();
    super.onClose();
  }
}
