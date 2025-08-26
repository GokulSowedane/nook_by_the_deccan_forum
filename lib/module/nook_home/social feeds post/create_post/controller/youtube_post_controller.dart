import 'dart:developer' as developer;

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_home/socal_feeds_post_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/view/nook_bottom_navigation_bar.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';
import 'package:uuid/uuid.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class YoutubePostController extends GetxController {
  final NookDataHomeController nookDataHomeController =
      Get.find<NookDataHomeController>();
  final UserProfileController userProfileController =
      Get.find<UserProfileController>();

  RxBool isUploading = false.obs;

  /// Uploads a YouTube post to Firestore
  Future<void> uploadYoutubePost({
    required BuildContext context,
    required String youtubeUrl,
    required String contentText,
  }) async {
    try {
      isUploading.value = true;
      _showLoadingDialog(context);

      // 1. Extract YouTube video ID
      String? videoId;
      try {
        videoId = YoutubePlayer.convertUrlToId(youtubeUrl);
      } catch (e) {
        developer.log('Error extracting YouTube video ID: $e');
        Get.back(); // close dialog
        Fluttertoast.showToast(msg: "Error processing YouTube URL");
        return;
      }

      if (videoId == null) {
        Get.back(); // close dialog
        Fluttertoast.showToast(msg: "Invalid YouTube URL");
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
      print("Debug - YouTube Post - User data:");
      print("  userId: $userId");
      print("  username: '$username'");
      print("  userImage: $userImage");
      print("  nookId: $nookId");

      if (userId == null || userId.isEmpty) {
        Get.back(); // Close dialog
        ScaffoldMessenger.of(
          // ignore: use_build_context_synchronously
          context,
        ).showSnackBar(
          SnackBar(
            content: Text("User ID is missing. Please try logging in again."),
          ),
        );
        return;
      }

      if (username.isEmpty || username == " ") {
        Get.back(); // Close dialog
        ScaffoldMessenger.of(
          // ignore: use_build_context_synchronously
          context,
        ).showSnackBar(
          SnackBar(
            content: Text(
              "User name is missing. Please complete your profile.",
            ),
          ),
        );
        return;
      }

      if (nookId == null || nookId.isEmpty) {
        Get.back(); // Close dialog
        ScaffoldMessenger.of(
          // ignore: use_build_context_synchronously
          context,
        ).showSnackBar(
          SnackBar(
            content: Text(
              "Nook data is missing. Please try refreshing the page.",
            ),
          ),
        );
        return;
      }

      // 3. Create post model
      final fileName = const Uuid().v4();

      final post = SocialFeedsPostModel(
        id: fileName,
        userId: userId,
        username: username,
        userImage:
            userImage ??
            "https://via.placeholder.com/150", // Default placeholder image
        content: contentText,
        type: PostType.youtube,
        mediaUrl: youtubeUrl, // store the actual URL
      );

      // 4. Upload to Firestore
      await _uploadPostToFirestore(post);

      Get.back(); // Close dialog
      Fluttertoast.showToast(
        msg: "YouTube post uploaded successfully!",
        toastLength: Toast.LENGTH_SHORT,
        backgroundColor: Colors.black,
        textColor: Colors.white,
      );

      Get.off(() => NookBottomNavigationBar(), arguments: {"nookId": nookId});
    } catch (e) {
      Get.back(); // Close dialog
      Fluttertoast.showToast(
        msg: e.toString(),
        backgroundColor: Colors.black,
        textColor: Colors.white,
      );
    } finally {
      isUploading.value = false;
    }
  }

  /// Firestore upload helper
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

  /// Firestore upload helper
  Future<void> updateYoutubePost(
    SocialFeedsPostModel post,
    String newUrl,
    BuildContext context,
  ) async {
    try {
      isUploading.value = true;
      _showLoadingDialog(context);

      // 1. Extract YouTube video ID
      String? videoId;
      try {
        videoId = YoutubePlayer.convertUrlToId(newUrl);
      } catch (e) {
        developer.log('Error extracting YouTube video ID: $e');
        Get.back(); // close dialog
        Fluttertoast.showToast(msg: "Error processing YouTube URL");
        return;
      }

      if (videoId == null) {
        Get.back(); // close dialog
        Fluttertoast.showToast(msg: "Invalid YouTube URL");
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
      Get.back(); // Close dialog
      Fluttertoast.showToast(
        msg: "YouTube post uploaded successfully!",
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
