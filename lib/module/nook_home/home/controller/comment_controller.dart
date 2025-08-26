import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/community_post_model/community_post_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_home/socal_feeds_post_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/social_feeds_post_controller.dart';

import '../../../../data/models/nook_home/social_feeds_comment_model.dart';

class CommentController extends GetxController {
  var comments = <SocialFeedsCommentModel>[].obs;
  var isLoading = false.obs;

  // Text controller for input field
  final commentTextController = Rx<String>('');

  void loadCommentsForUser(String userId, SocialFeedsPostModel postModel) {
    isLoading.value = true;
    final nookId = Get.find<NookDataHomeController>().nookModel.value?.docID;

    if (nookId == null) {
      isLoading.value = false;
      return;
    }

    FirebaseFirestore.instance
        .collection("nook")
        .doc(nookId)
        .collection("Social Feeds Post")
        .doc(postModel.id)
        .collection("comments")
        .orderBy("createdAt", descending: false)
        .snapshots()
        .listen((QuerySnapshot snapshot) {
          comments.value =
              snapshot.docs.map((doc) {
                final data = doc.data() as Map<String, dynamic>;
                return SocialFeedsCommentModel.fromJson(data, id: doc.id);
              }).toList();

          isLoading.value = false;
        });
  }

  void loadCommentsForCommunityPost(
    String userId,
    CommunityPostModel postModel,
  ) {
    isLoading.value = true;
    final nookId = Get.find<NookDataHomeController>().nookModel.value?.docID;

    if (nookId == null) {
      isLoading.value = false;
      return;
    }

    FirebaseFirestore.instance
        .collection("nook")
        .doc(nookId)
        .collection("community_posts")
        .doc(postModel.id)
        .collection("comments")
        .orderBy("createdAt", descending: false)
        .snapshots()
        .listen((QuerySnapshot snapshot) {
          comments.value =
              snapshot.docs.map((doc) {
                final data = doc.data() as Map<String, dynamic>;
                return SocialFeedsCommentModel.fromJson(data, id: doc.id);
              }).toList();

          isLoading.value = false;
        });
  }

  void addComment(
    String userId,
    String username,
    String userImage,
    SocialFeedsPostModel postModel,
  ) async {
    final text = commentTextController.value.trim();
    if (text.isEmpty) return;

    final nookId = Get.find<NookDataHomeController>().nookModel.value?.docID;
    if (nookId == null) return;

    final commentDoc =
        FirebaseFirestore.instance
            .collection("nook")
            .doc(nookId)
            .collection("Social Feeds Post")
            .doc(postModel.id)
            .collection("comments")
            .doc();

    final newComment = SocialFeedsCommentModel(
      userId: userId,
      username: username,
      userImage: userImage,
      text: text,
      createdAt: Timestamp.now(),
      likes: [],
      replies: [],
    );

    await commentDoc.set(newComment.toJson()).then((value) async {
      await FirebaseFirestore.instance
          .collection("nook")
          .doc(nookId)
          .collection("Social Feeds Post")
          .doc(postModel.id)
          .update({'comments': FieldValue.increment(1)});

      // Update the local post comment count immediately
      try {
        final postController = Get.find<SocialFeedsPostController>();
        final newCommentCount = postModel.comments + 1;
        postController.updateCommentCount(postModel.id, newCommentCount);
      } catch (e) {
        print('Error updating local comment count: $e');
      }
    });

    commentTextController.value = '';
  }

  void addCommentToCommunityPost(
    String userId,
    String username,
    String userImage,
    CommunityPostModel postModel,
  ) async {
    final text = commentTextController.value.trim();
    if (text.isEmpty) return;

    final nookId = Get.find<NookDataHomeController>().nookModel.value?.docID;
    if (nookId == null) return;

    final commentDoc =
        FirebaseFirestore.instance
            .collection("nook")
            .doc(nookId)
            .collection("community_posts")
            .doc(postModel.id)
            .collection("comments")
            .doc();

    final newComment = SocialFeedsCommentModel(
      userId: userId,
      username: username,
      userImage: userImage,
      text: text,
      createdAt: Timestamp.now(),
      likes: [],
      replies: [],
    );

    await commentDoc.set(newComment.toJson()).then((value) async {
      await FirebaseFirestore.instance
          .collection("nook")
          .doc(nookId)
          .collection("community_posts")
          .doc(postModel.id)
          .update({'commentCount': FieldValue.increment(1)});
    });

    commentTextController.value = '';
  }

  void toggleLikeOnComment({
    required String commentId,
    required dynamic
    postModel, // Can be either SocialFeedsPostModel or CommunityPostModel
  }) async {
    final nookId = Get.find<NookDataHomeController>().nookModel.value?.docID;
    if (nookId == null) return;

    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    if (currentUserId == null) return;

    final String collectionName =
        postModel is CommunityPostModel
            ? "community_posts"
            : "Social Feeds Post";

    final commentRef = FirebaseFirestore.instance
        .collection("nook")
        .doc(nookId)
        .collection(collectionName)
        .doc(postModel.id)
        .collection("comments")
        .doc(commentId);

    final snapshot = await commentRef.get();
    if (!snapshot.exists) return;

    final data = snapshot.data()!;
    final List<String> likes = List<String>.from(data['likes'] ?? []);

    if (likes.contains(currentUserId)) {
      likes.remove(currentUserId); // Unlike
    } else {
      likes.add(currentUserId); // Like
    }

    await commentRef.update({'likes': likes});
  }
}
