// controllers/upload_video_controller.dart
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_home/socal_feeds_post_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/view/nook_bottom_navigation_bar.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user_home/controller/nook_change_controller.dart';
import 'package:uuid/uuid.dart';
import 'package:video_player/video_player.dart';

class UploadVideoController extends GetxController {
  late final NookChangeController _communityController;
  // late final UserController userController;
  final UserProfileController userProfileController =
      Get.find<UserProfileController>();
  final NookDataHomeController nookDataHomeController =
      Get.find<NookDataHomeController>();
  RxDouble uploadProgress = 0.0.obs;
  final TextEditingController textEditingController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  RxBool isDataUploading = false.obs;
  RxBool isControlsVisible = true.obs;
  RxBool isMuted = false.obs;
  final ImagePicker picker = ImagePicker();
  Rxn<File> videoFile = Rxn<File>();
  Rxn<File> pickedVideo = Rxn<File>();
  Rxn<String> videoDownloadUrl = Rxn<String>();
  Rxn<String> thumbnailUrl = Rxn<String>();
  RxBool isVideoSelected = false.obs;
  Rxn<VideoPlayerController> videoPlayerController =
      Rxn<VideoPlayerController>();
  Rx<Color> selectedColor = Colors.white.obs;
  // UserProfileModel? userData;

  String get currentCommunityId => _communityController.currentCommunityId;

  @override
  void onClose() {
    textEditingController.dispose();
    videoPlayerController.value?.dispose();
    super.onClose();
  }

  Future<void> pickVideo(BuildContext context) async {
    final file = await pickVideoFromGallery(context);
    if (file != null) {
      pickedVideo.value = file;
      isVideoSelected.value = true;
      initializeVideoPlayer(file);
    }
  }

  Future<File?> pickVideoFromGallery(BuildContext context) async {
    try {
      final XFile? video = await picker.pickVideo(
        source: ImageSource.gallery,
        maxDuration: const Duration(seconds: 60),
      );

      if (video != null) {
        final fileSize = await video.length();
        const maxSizeInBytes = 75 * 1024 * 1024;

        if (fileSize > maxSizeInBytes) {
          ScaffoldMessenger.of(
            // ignore: use_build_context_synchronously
            context,
          ).showSnackBar(
            SnackBar(content: Text("Video exceeds the size limit of 75 MB.")),
          );

          return null;
        }

        videoFile.value = File(video.path);
        return videoFile.value;
      }
    } catch (e) {
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(
        SnackBar(content: Text("Failed to pick video: ${e.toString()}")),
      );
    }
    return null;
  }

  void initializeVideoPlayer(File videoFile) {
    videoPlayerController.value = VideoPlayerController.file(videoFile)
      ..initialize().then((_) {
        update();
        videoPlayerController.value?.play();
      });
  }

  Future<void> uploadVideoMainFunction(
    File uploadFile,
    BuildContext context,
  ) async {
    try {
      isDataUploading.value = true;
      uploadProgress.value = 0.0;

      _showProgressDialog(context);

      final videoUrl = await uploadVideoToFirebase(uploadFile);
      final postId = const Uuid().v4();

      final user = userProfileController.userProfile.value;
      final nook = nookDataHomeController.nookModel.value;

      // Debug logging
      print("Debug - Upload Video - User data:");
      print("  user: ${user?.toString()}");
      print("  nook: ${nook?.toString()}");

      if (user == null) {
        Get.back(); // Close dialog
        Fluttertoast.showToast(
          msg: "User data is missing. Please try logging in again.",
        );
        return;
      }

      if (user.userUID == null || user.userUID!.isEmpty) {
        Get.back(); // Close dialog
        Fluttertoast.showToast(
          msg: "User ID is missing. Please try logging in again.",
        );
        return;
      }

      if (user.firstName == null ||
          user.lastName == null ||
          user.firstName!.isEmpty ||
          user.lastName!.isEmpty) {
        Get.back(); // Close dialog
        Fluttertoast.showToast(
          msg: "User name is missing. Please complete your profile.",
        );
        return;
      }

      if (nook == null) {
        Get.back(); // Close dialog
        Fluttertoast.showToast(
          msg: "Nook data is missing. Please try refreshing the page.",
        );
        return;
      }

      final post = SocialFeedsPostModel(
        id: postId,
        userId: user.userUID!,
        username: "${user.firstName ?? ''} ${user.lastName ?? ''}".trim(),
        userImage:
            user.userImageURL ??
            "https://via.placeholder.com/150", // Default placeholder image
        content: textEditingController.text.trim(),
        type: PostType.video,
        mediaUrl: videoUrl,
      );

      final postRef = FirebaseFirestore.instance
          .collection("nook")
          .doc(nook.docID)
          .collection('videos');

      await postRef.doc(postId).set(post.toMap());

      Get.back(); // Close dialog
      Fluttertoast.showToast(msg: "Video uploaded successfully!");
      // Get.until((route) => Get.currentRoute == "/nookBottomNavigationPage");

      Get.off(
        () => NookBottomNavigationBar(),
        arguments: {"nookId": nookDataHomeController.nookModel.value!.docID},
      );
    } catch (e) {
      Get.back(); // Close dialog
      Fluttertoast.showToast(
        msg: "Upload failed: ${e.toString()}",
        backgroundColor: Colors.black,
        textColor: Colors.white,
      );
    } finally {
      isDataUploading.value = false;
    }
  }

  Future<String> uploadVideoToFirebase(File file) async {
    final fileName = const Uuid().v4();
    final ref = FirebaseStorage.instance.ref().child(
      "social_posts/videos/$fileName.mp4",
    );

    final uploadTask = ref.putFile(
      file,
      SettableMetadata(contentType: "video/mp4"),
    );

    uploadTask.snapshotEvents.listen((event) {
      if (event.totalBytes > 0) {
        uploadProgress.value = event.bytesTransferred / event.totalBytes;
      }
    });

    await uploadTask;
    return await ref.getDownloadURL();
  }

  void _showProgressDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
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

  void toggleControlsVisibility() {
    isControlsVisible.value = !isControlsVisible.value;
  }

  void togglePlayPause() {
    if (videoPlayerController.value != null) {
      if (videoPlayerController.value!.value.isPlaying) {
        videoPlayerController.value!.pause();
      } else {
        videoPlayerController.value!.play();
      }
      update();
    }
  }

  void seekForward() {
    if (videoPlayerController.value != null) {
      videoPlayerController.value!.seekTo(
        videoPlayerController.value!.value.position +
            const Duration(seconds: 10),
      );
    }
  }

  void seekBackward() {
    if (videoPlayerController.value != null) {
      videoPlayerController.value!.seekTo(
        videoPlayerController.value!.value.position -
            const Duration(seconds: 10),
      );
    }
  }

  void toggleMute() {
    if (videoPlayerController.value != null) {
      isMuted.value = !isMuted.value;
      videoPlayerController.value!.setVolume(isMuted.value ? 0 : 1);
      update();
    }
  }
}
