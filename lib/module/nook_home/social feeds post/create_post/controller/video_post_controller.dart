import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_home/socal_feeds_post_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/view/nook_bottom_navigation_bar.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';
import 'package:uuid/uuid.dart';

class VideoPostController extends GetxController {
  final NookDataHomeController nookDataHomeController =
      Get.find<NookDataHomeController>();
  final UserProfileController userProfileController =
      Get.find<UserProfileController>();

  RxBool isUploading = false.obs;
  RxDouble uploadProgress = 0.0.obs;

  Future<void> uploadVideoPost({
    required BuildContext context,
    required File videoFile,
    required String contentText,
  }) async {
    try {
      isUploading.value = true;
      uploadProgress.value = 0.0;
      _showProgressDialog(context);

      // Generate unique file name
      final fileName = const Uuid().v4();

      // Prepare Firebase Storage reference
      final ref = FirebaseStorage.instance.ref().child(
        "social_posts/videos/$fileName.mp4",
      );

      final uploadTask = ref.putFile(
        videoFile,
        SettableMetadata(contentType: "video/mp4"),
      );

      // Monitor progress
      uploadTask.snapshotEvents.listen((TaskSnapshot snapshot) {
        if (snapshot.totalBytes > 0) {
          uploadProgress.value =
              snapshot.bytesTransferred / snapshot.totalBytes;
        }
      });

      // Wait for completion
      final snapshot = await uploadTask;
      final videoUrl = await snapshot.ref.getDownloadURL();

      // Get user and nook info
      final user = userProfileController.userProfile.value;
      final userId = user?.userUID;
      final username =
          "${user?.firstName ?? ''} ${user?.lastName ?? ''}".trim();
      final userImage = user?.userImageURL;
      final nookId = nookDataHomeController.nookModel.value?.docID;

      // Debug logging
      print("Debug - Video Post - User data:");
      print("  userId: $userId");
      print("  username: '$username'");
      print("  userImage: $userImage");
      print("  nookId: $nookId");

      if (userId == null || userId.isEmpty) {
        Get.back(); // Close dialog
        Fluttertoast.showToast(
          msg: "User ID is missing. Please try logging in again.",
        );
        return;
      }

      if (username.isEmpty || username == " ") {
        Get.back(); // Close dialog
        Fluttertoast.showToast(
          msg: "User name is missing. Please complete your profile.",
        );
        return;
      }

      if (nookId == null || nookId.isEmpty) {
        Get.back(); // Close dialog
        Fluttertoast.showToast(
          msg: "Nook data is missing. Please try refreshing the page.",
        );
        return;
      }

      // Create post
      final post = SocialFeedsPostModel(
        id: fileName,
        userId: userId,
        username: username,
        userImage:
            userImage ??
            "https://via.placeholder.com/150", // Default placeholder image
        content: contentText,
        type: PostType.video,
        mediaUrl: videoUrl,
      );

      // Upload to Firestore
      await _uploadPostToFirestore(post);

      Get.back(); // Close loading dialog
      Fluttertoast.showToast(
        msg: "Video post uploaded successfully!",
        toastLength: Toast.LENGTH_SHORT,
        backgroundColor: Colors.black,
        textColor: Colors.white,
      );

      Get.off(() => NookBottomNavigationBar(), arguments: {"nookId": nookId});
    } catch (e) {
      Get.back(); // Close dialog
      Fluttertoast.showToast(
        msg: "Error: ${e.toString()}",
        backgroundColor: Colors.black,
        textColor: Colors.white,
      );
    } finally {
      isUploading.value = false;
    }
  }

  Future<void> _uploadPostToFirestore(SocialFeedsPostModel post) async {
    final nookId = nookDataHomeController.nookModel.value?.docID;
    if (nookId != null && nookId.isNotEmpty) {
      final postsRef = FirebaseFirestore.instance
          .collection("nook")
          .doc(nookId)
          .collection("videos");
      await postsRef.doc(post.id).set(post.toMap());
    }
  }

  /// Shows progress dialog and blocks user from going back
  void _showProgressDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false, // Don't allow dismiss
      builder: (_) {
        return WillPopScope(
          onWillPop: () async => false,
          child: Obx(
            () => AlertDialog(
              backgroundColor: Colors.white,
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("Uploading video..."),
                  const SizedBox(height: 20),
                  LinearProgressIndicator(
                    value: uploadProgress.value,
                    minHeight: 6,
                    backgroundColor: Colors.grey[300],
                    color: Colors.blueAccent,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "${(uploadProgress.value * 100).toStringAsFixed(0)}%",
                    style: const TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
