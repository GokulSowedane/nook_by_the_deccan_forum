import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_home/socal_feeds_post_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/view/nook_bottom_navigation_bar.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';
import 'package:uuid/uuid.dart';

class WebUrlPostController extends GetxController {
  final NookDataHomeController nookDataHomeController =
      Get.find<NookDataHomeController>();
  final UserProfileController userProfileController =
      Get.find<UserProfileController>();

  RxBool isUploading = false.obs;

  /// Uploads a web URL post to Firestore
  Future<void> uploadWebPost({
    required BuildContext context,
    required String webUrl,
    required String contentText,
  }) async {
    try {
      isUploading.value = true;
      _showLoadingDialog(context);

      // 1. Validate URL (basic)
      if (!Uri.tryParse(webUrl)!.hasAbsolutePath) {
        Get.back();
        Fluttertoast.showToast(msg: "Invalid web URL");
        return;
      }

      // 2. Get user & nook details
      final user = userProfileController.userProfile.value;
      final userId = user?.userUID;
      final username =
          "${user?.firstName ?? ''} ${user?.lastName ?? ''}".trim();
      final userImage = user?.userImageURL;
      final nookId = nookDataHomeController.nookModel.value?.docID;

      // Debug logging
      print("Debug - Web URL Post - User data:");
      print("  userId: $userId");
      print("  username: '$username'");
      print("  userImage: $userImage");
      print("  nookId: $nookId");

      if (userId == null || userId.isEmpty) {
        Get.back();
        Fluttertoast.showToast(
          msg: "User ID is missing. Please try logging in again.",
        );
        return;
      }

      if (username.isEmpty || username == " ") {
        Get.back();
        Fluttertoast.showToast(
          msg: "User name is missing. Please complete your profile.",
        );
        return;
      }

      if (nookId == null || nookId.isEmpty) {
        Get.back();
        Fluttertoast.showToast(
          msg: "Nook data is missing. Please try refreshing the page.",
        );
        return;
      }

      // 3. Create post
      final fileName = const Uuid().v4();
      final post = SocialFeedsPostModel(
        id: fileName,
        userId: userId,
        username: username,
        userImage:
            userImage ??
            "https://via.placeholder.com/150", // Default placeholder image
        content: contentText,
        type: PostType.web,
        mediaUrl: webUrl, // store the web link
      );

      // 4. Upload to Firestore
      await _uploadPostToFirestore(post);

      Get.back(); // Close loading dialog
      Fluttertoast.showToast(
        msg: "Web URL post uploaded successfully!",
        toastLength: Toast.LENGTH_SHORT,
        backgroundColor: Colors.black,
        textColor: Colors.white,
      );

      Get.off(() => NookBottomNavigationBar(), arguments: {"nookId": nookId});
    } catch (e) {
      Get.back();
      Fluttertoast.showToast(
        msg: e.toString(),
        backgroundColor: Colors.black,
        textColor: Colors.white,
      );
    } finally {
      isUploading.value = false;
    }
  }

  /// Firestore helper
  Future<void> _uploadPostToFirestore(SocialFeedsPostModel post) async {
    final nookId = nookDataHomeController.nookModel.value?.docID;
    if (nookId != null && nookId.isNotEmpty) {
      final postsRef = FirebaseFirestore.instance
          .collection("nook")
          .doc(nookId)
          .collection("Social Feeds Post");
      await postsRef.doc(post.id).set(post.toMap());
    }
  }

  /// Firestore helper
  Future<void> updateWebUrlPost(
    SocialFeedsPostModel post,
    String newUrl,
    BuildContext context,
  ) async {
    try {
      isUploading.value = true;
      _showLoadingDialog(context);

      // 1. Validate URL (basic)
      if (!Uri.tryParse(newUrl)!.hasAbsolutePath) {
        Get.back();
        Fluttertoast.showToast(msg: "Invalid web URL");
        return;
      }
      final nookId = nookDataHomeController.nookModel.value?.docID;
      if (nookId != null && nookId.isNotEmpty) {
        final postsRef = FirebaseFirestore.instance
            .collection("nook")
            .doc(nookId)
            .collection("Social Feeds Post");
        await postsRef.doc(post.id).update({"mediaUrl": newUrl});
      }

      Get.back(); // Close loading dialog
      Fluttertoast.showToast(
        msg: "Web URL post uploaded successfully!",
        toastLength: Toast.LENGTH_SHORT,
        backgroundColor: Colors.black,
        textColor: Colors.white,
      );

      Get.off(() => NookBottomNavigationBar(), arguments: {"nookId": nookId});
    } on FirebaseException catch (e) {
      Fluttertoast.showToast(msg: e.message.toString());
    }
  }

  /// Loading dialog
  void _showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (_) => WillPopScope(
            onWillPop: () async => false,
            child: const AlertDialog(
              backgroundColor: Colors.white,
              content: Row(
                children: [
                  CircularProgressIndicator(),
                  SizedBox(width: 16),
                  Text("Uploading...", style: TextStyle(fontSize: 16)),
                ],
              ),
            ),
          ),
    );
  }
}
