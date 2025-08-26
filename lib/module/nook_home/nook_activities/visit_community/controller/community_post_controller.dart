import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/community_post_model/community_post_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/community_post_model/post_report_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

class CommunityPostController extends GetxController {
  final RxList<CommunityPostModel> posts = <CommunityPostModel>[].obs;

  final RxBool isLoading = false.obs;
  final RxMap<String, RxBool> postLikes = <String, RxBool>{}.obs;
  final RxMap<String, RxInt> likeCounts = <String, RxInt>{}.obs;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final UserProfileController _userController =
      Get.find<UserProfileController>();
  final NookDataHomeController _nookDataController =
      Get.find<NookDataHomeController>();

  @override
  void onInit() {
    super.onInit();
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    try {
      isLoading.value = true;
      final nookId = _nookDataController.nookModel.value?.docID;
      final querySnapshot =
          await _firestore
              .collection('nook')
              .doc(nookId)
              .collection('community_posts')
              .orderBy('createdAt', descending: true)
              .get();

      posts.value =
          querySnapshot.docs
              .map((doc) => CommunityPostModel.fromMap(doc.data()))
              .toList();

      // Initialize reaction tracking for each post
      for (var post in posts) {
        postLikes[post.id] = false.obs;
        likeCounts[post.id] = post.likeCount.obs;
      }
    } catch (e) {
      log('Error fetching posts: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> createPost({
    required String content,
    String? mediaUrl,
    String type = 'text',
  }) async {
    try {
      final user = _userController.userProfile.value;
      final nookId = _nookDataController.nookModel.value?.docID;
      if (user == null || nookId == null) return;

      final postRef =
          _firestore
              .collection('nook')
              .doc(nookId)
              .collection('community_posts')
              .doc();

      final post = CommunityPostModel(
        id: postRef.id,
        userId: _auth.currentUser!.uid,
        username: '${user.firstName} ${user.lastName}',
        userImage: user.userImageURL ?? '',
        content: content,
        type: type,
        commentCount: 0,
        likes: [],
        likeCount: 0,
        createdAt: DateTime.now(),
      );

      await postRef.set(post.toMap());
      log("successfully posted");
      await fetchPosts();
    } catch (e) {
      log('Error creating post: $e');
    }
  }

  Future<void> toggleLike(CommunityPostModel post) async {
    try {
      final userId = _auth.currentUser!.uid;
      final nookId = _nookDataController.nookModel.value?.docID;
      if (nookId == null) return;

      final postRef = _firestore
          .collection('nook')
          .doc(nookId)
          .collection('community_posts')
          .doc(post.id);

      final isLiked = post.likes.contains(userId);
      List<String> updatedLikes = List.from(post.likes);

      if (isLiked) {
        // Remove like
        updatedLikes.remove(userId);
      } else {
        // Add like
        updatedLikes.add(userId);
      }

      await postRef.update({
        'likes': updatedLikes,
        'likeCount': updatedLikes.length,
      });

      // Update local state
      postLikes[post.id]?.value = !isLiked;
      likeCounts[post.id]?.value = updatedLikes.length;

      // Refresh posts to get updated data
      await fetchPosts();
    } catch (e) {
      log('Error toggling like: $e');
    }
  }

  String getTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 365) {
      return '${(difference.inDays / 365).floor()}y';
    } else if (difference.inDays > 30) {
      return '${(difference.inDays / 30).floor()}mo';
    } else if (difference.inDays > 0) {
      return '${difference.inDays}d';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m';
    } else {
      return 'now';
    }
  }

  Future<void> editPost(CommunityPostModel post, String newContent) async {
    try {
      final nookId = _nookDataController.nookModel.value?.docID;
      if (nookId == null) return;

      await _firestore
          .collection('nook')
          .doc(nookId)
          .collection('community_posts')
          .doc(post.id)
          .update({'content': newContent});

      await fetchPosts();
    } catch (e) {
      log('Error editing post: $e');
    }
  }

  Future<void> deletePost(CommunityPostModel post) async {
    try {
      final nookId = _nookDataController.nookModel.value?.docID;
      if (nookId == null) return;

      await _firestore
          .collection('nook')
          .doc(nookId)
          .collection('community_posts')
          .doc(post.id)
          .delete();

      await fetchPosts();
    } catch (e) {
      log('Error deleting post: $e');
    }
  }

  Future<void> reportPost(
    CommunityPostModel post,
    String reason,
    String? additionalInfo,
  ) async {
    try {
      final user = _userController.userProfile.value;
      final nookId = _nookDataController.nookModel.value?.docID;
      if (user == null || nookId == null) return;

      final reportRef =
          _firestore
              .collection('nook')
              .doc(nookId)
              .collection('community_post_report')
              .doc();

      final report = PostReportModel(
        id: reportRef.id,
        userId: _auth.currentUser!.uid,
        reporterName: '${user.firstName} ${user.lastName}',
        reporterImage: user.userImageURL ?? '',
        postId: post.id,
        postContent: post.content,
        postAuthorName: post.username,
        postAuthorId: post.userId,
        reason: reason,
        additionalInfo: additionalInfo,
        status: 'pending',
        reportedAt: DateTime.now(),
      );

      await reportRef.set(report.toMap());
    } catch (e) {
      log('Error reporting post: $e');
    }
  }
}
