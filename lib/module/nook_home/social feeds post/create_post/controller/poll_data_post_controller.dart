import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_home/socal_feeds_post_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/view/nook_bottom_navigation_bar.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';
import 'package:uuid/uuid.dart';

class PollPostController extends GetxController {
  final TextEditingController pollQuestionController = TextEditingController();
  final List<TextEditingController> optionControllers = List.generate(
    4,
    (_) => TextEditingController(),
  );

  final formKey = GlobalKey<FormState>();
  RxBool isPosting = false.obs;

  final userProfileController = Get.find<UserProfileController>();
  final nookDataHomeController = Get.find<NookDataHomeController>();

  void addOptionField() {
    if (optionControllers.length < 6) {
      optionControllers.add(TextEditingController());
      update();
    }
  }

  void removeOptionField(int index) {
    if (optionControllers.length > 2) {
      optionControllers.removeAt(index);
      update();
    }
  }

  Future<void> submitPoll(BuildContext context) async {
    final question = pollQuestionController.text.trim();
    final options =
        optionControllers
            .map((e) => e.text.trim())
            .where((e) => e.isNotEmpty)
            .toList();

    if (question.isEmpty || options.length < 2) {
      Fluttertoast.showToast(
        msg: "Please enter a question and at least 2 options.",
      );
      return;
    }

    try {
      isPosting.value = true;
      _showLoadingDialog(context);

      final postId = const Uuid().v4();
      final user = userProfileController.userProfile.value;
      final nook = nookDataHomeController.nookModel.value;

      // Debug logging
      print("Debug - Poll Post - User data:");
      print("  user: ${user?.toString()}");
      print("  nook: ${nook?.toString()}");

      if (user == null) {
        Get.close(1); // Close dialog
        Fluttertoast.showToast(
          msg: "User data is missing. Please try logging in again.",
        );
        return;
      }

      if (user.userUID == null || user.userUID!.isEmpty) {
        Get.close(1); // Close dialog
        Fluttertoast.showToast(
          msg: "User ID is missing. Please try logging in again.",
        );
        return;
      }

      if (user.firstName == null ||
          user.lastName == null ||
          user.firstName!.isEmpty ||
          user.lastName!.isEmpty) {
        Get.close(1); // Close dialog
        Fluttertoast.showToast(
          msg: "User name is missing. Please complete your profile.",
        );
        return;
      }

      if (nook == null) {
        Get.close(1); // Close dialog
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
        content: question,
        type: PostType.poll,
        pollOptions: options,
        pollVotes: {},
      );

      await FirebaseFirestore.instance
          .collection("nook")
          .doc(nook.docID)
          .collection("Social Feeds Post")
          .doc(postId)
          .set(post.toMap());

      Get.back(); // Close dialog
      Fluttertoast.showToast(msg: "Poll posted successfully!");

      // Navigate back to feed page
      Get.off(
        () => NookBottomNavigationBar(),
        arguments: {"nookId": nook.docID},
      );
    } catch (e) {
      Get.back(); // Close dialog
      Fluttertoast.showToast(msg: "Failed to post poll: $e");
    } finally {
      isPosting.value = false;
    }
  }

  void _showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (_) => WillPopScope(
            onWillPop: () async => false,
            child: AlertDialog(
              backgroundColor: Colors.white,
              content: Row(
                children: const [
                  CircularProgressIndicator(),
                  SizedBox(width: 16),
                  Text("Posting poll...", style: TextStyle(fontSize: 16)),
                ],
              ),
            ),
          ),
    );
  }

  @override
  void onClose() {
    pollQuestionController.dispose();
    for (final c in optionControllers) {
      c.dispose();
    }
    super.onClose();
  }
}
