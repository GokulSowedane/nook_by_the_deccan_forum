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

class ImagePostController extends GetxController {
  final NookDataHomeController nookDataHomeController =
      Get.find<NookDataHomeController>();
  final UserProfileController userProfileController =
      Get.find<UserProfileController>();

  RxBool isUploading = false.obs;

  Future<void> uploadImage({
    required BuildContext context,
    required File imageFile,
    required String contentText,
  }) async {
    try {
      isUploading.value = true;
      _showLoadingDialog(context);

      // 1. Upload image to Firebase Storage
      String fileName = const Uuid().v4();
      Reference ref = FirebaseStorage.instance.ref().child(
        "social_posts/images/$fileName.jpg",
      );
      UploadTask uploadTask = ref.putFile(imageFile);
      TaskSnapshot snapshot = await uploadTask;
      String imageUrl = await snapshot.ref.getDownloadURL();

      // 2. Get user details
      final user = userProfileController.userProfile.value;
      final userId = user?.userUID;
      final username =
          "${user?.firstName ?? ''} ${user?.lastName ?? ''}".trim();
      final userImage = user?.userImageURL;
      final nookId = nookDataHomeController.nookModel.value?.docID;

      // Debug logging
      print("Debug - User data:");
      print("  userId: $userId");
      print("  username: '$username'");
      print("  userImage: $userImage");
      print("  nookId: $nookId");
      print("  user object: ${user.toString()}");

      // Check for required fields - allow posting with basic info even without profile image
      if (userId == null || userId.isEmpty) {
        Get.back(); // Close dialog
        Get.back(); // Close the page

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
        Get.back(); // Close the page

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
        Get.back(); // Close the page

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

      // 3. Create post
      final post = SocialFeedsPostModel(
        id: fileName,
        userId: userId,
        username: username,
        userImage:
            userImage ??
            "https://via.placeholder.com/150", // Default placeholder image
        content: contentText,
        type: PostType.image,
        mediaUrl: imageUrl,
      );

      // 4. Upload post
      await _uploadPostToFirestore(post);

      Get.back(); // Close dialog
      Get.off(() => NookBottomNavigationBar(), arguments: {"nookId": nookId});
      Fluttertoast.showToast(
        msg: "Uploaded sucessfully",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.black,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    } catch (e) {
      Get.back(); // Close dialog
      Fluttertoast.showToast(
        msg: e.toString(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.black,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    } finally {
      isUploading.value = false;
    }
  }

  /// Upload to Firestore
  Future<void> _uploadPostToFirestore(SocialFeedsPostModel post) async {
    if (nookDataHomeController.nookModel.value!.docID.isNotEmpty) {
      final postsRef = FirebaseFirestore.instance
          .collection("nook")
          .doc(nookDataHomeController.nookModel.value!.docID)
          .collection("Social Feeds Post");
      await postsRef.doc(post.id).set(post.toMap());
    }
  }

  /// Loading dialog
  void _showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false, // Prevent dismiss by tapping outside
      builder: (context) {
        return WillPopScope(
          onWillPop: () async => false, // Prevent back button
          child: AlertDialog(
            backgroundColor: Colors.white,
            elevation: 10,
            content: Row(
              children: [
                const CircularProgressIndicator(),
                const SizedBox(width: 16),
                const Text("Uploading...", style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
        );
      },
    );
  }

  //// update image title
  ///
  ///

  Future<void> updateTextPost(
    BuildContext context,
    String docID,
    TextEditingController controller,
  ) async {
    final nookID = nookDataHomeController.nookModel.value?.docID;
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
}
