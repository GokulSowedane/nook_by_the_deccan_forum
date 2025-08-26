import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_home/socal_feeds_post_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user_home/controller/nook_change_controller.dart';

class SocialFeedsPostController extends GetxController {
  final posts = <SocialFeedsPostModel>[].obs;

  // Create a map of postId -> like state
  final Map<String, RxBool> postLikes = {};
  final Map<String, RxInt> likeCounts = {};
  final Map<String, RxInt> commentCounts = {}; // Add comment count tracking
  RxBool isDataLoading = false.obs;

  StreamSubscription<QuerySnapshot>? _postsSubscription;

  void initReactionState(
    List<SocialFeedsPostModel> fetchedPosts,
    String userId,
  ) {
    for (var post in fetchedPosts) {
      final isLiked = post.userReactions[userId] == 'like';
      postLikes[post.id] = (isLiked).obs;
      likeCounts[post.id] = (post.reactions['like'] ?? 0).obs;
      commentCounts[post.id] =
          (post.comments).obs; // Initialize comment count tracking
    }
  }

  void reloadPosts() {
    fetchPosts(); // this already handles loading and updating
  }

  // Method to update comment count for a specific post
  void updateCommentCount(String postId, int newCount) {
    if (commentCounts.containsKey(postId)) {
      commentCounts[postId]?.value = newCount;
    }

    // Also update the post object in the list
    final postIndex = posts.indexWhere((post) => post.id == postId);
    if (postIndex != -1) {
      final updatedPost = posts[postIndex].copyWith(comments: newCount);
      posts[postIndex] = updatedPost;
    }
  }

  Future<void> fetchPosts() async {
    try {
      isDataLoading(true);
      final nookID = Get.find<NookChangeController>().currentCommunityId;
      final userid = FirebaseAuth.instance.currentUser!.uid;

      // Cancel existing subscription if any
      _postsSubscription?.cancel();

      // Set up real-time listener
      _postsSubscription = FirebaseFirestore.instance
          .collection('nook')
          .doc(nookID)
          .collection("Social Feeds Post")
          .orderBy('createdAt', descending: true)
          .snapshots()
          .listen((QuerySnapshot snapshot) {
            final fetchedPosts =
                snapshot.docs
                    .map(
                      (doc) => SocialFeedsPostModel.fromMap(
                        doc.data() as Map<String, dynamic>,
                      ),
                    )
                    .toList();
            posts.assignAll(fetchedPosts);
            initReactionState(fetchedPosts, userid);
            isDataLoading(false);
          });
    } catch (e) {
      isDataLoading(false);
      print('Error fetching posts: $e');
    }
  }

  void toggleLike(SocialFeedsPostModel post) async {
    final postId = post.id;
    final nookId = Get.find<NookDataHomeController>().nookModel.value?.docID;
    final userId = FirebaseAuth.instance.currentUser!.uid;

    final docRef = FirebaseFirestore.instance
        .collection('nook')
        .doc(nookId)
        .collection('Social Feeds Post')
        .doc(postId);

    await FirebaseFirestore.instance.runTransaction((tx) async {
      final snap = await tx.get(docRef);
      if (!snap.exists) return;

      final data = snap.data()!;
      final currentReactions = Map<String, int>.from(data['reactions'] ?? {});
      final userReactions = Map<String, String>.from(
        data['userReactions'] ?? {},
      );

      final alreadyLiked = userReactions[userId] == 'like';

      if (alreadyLiked) {
        currentReactions['like'] = (currentReactions['like'] ?? 1) - 1;
        userReactions.remove(userId);
      } else {
        currentReactions['like'] = (currentReactions['like'] ?? 0) + 1;
        userReactions[userId] = 'like';
      }

      tx.update(docRef, {
        'reactions': currentReactions,
        'userReactions': userReactions,
      });

      // ✅ Update local state
      postLikes[postId]?.value = !alreadyLiked;
      likeCounts[postId]?.value = currentReactions['like']!;
    });
  }

  String getTimeAgo(Timestamp timestamp) {
    final difference = DateTime.now().difference(timestamp.toDate());
    if (difference.inSeconds < 60) return 'Just now';
    if (difference.inMinutes < 60) return '${difference.inMinutes} min ago';
    if (difference.inHours < 24) return '${difference.inHours} hrs ago';
    if (difference.inDays < 7) return '${difference.inDays} days ago';
    return '${timestamp.toDate().day}/${timestamp.toDate().month}/${timestamp.toDate().year}';
  }

  Future<void> deletePost({
    required BuildContext context,
    required String postId,
  }) async {
    final nookId = Get.find<NookDataHomeController>().nookModel.value?.docID;
    if (nookId == null) return;

    try {
      await FirebaseFirestore.instance
          .collection('nook')
          .doc(nookId)
          .collection("Social Feeds Post")
          .doc(postId)
          .delete();

      await fetchPosts();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('The post has been deleted successfully.'),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Failed to delete post.')));
    }
  }

  /// Update poll votes for a specific post
  Future<void> updatePollVote(
    String postId,
    String option,
    String userId,
  ) async {
    final nookId = Get.find<NookDataHomeController>().nookModel.value?.docID;
    if (nookId == null) return;

    final docRef = FirebaseFirestore.instance
        .collection('nook')
        .doc(nookId)
        .collection('Social Feeds Post')
        .doc(postId);

    await FirebaseFirestore.instance.runTransaction((tx) async {
      final snap = await tx.get(docRef);
      if (!snap.exists) {
        throw Exception('Post not found');
      }

      final data = snap.data()!;
      final pollVotes = Map<String, int>.from(data['pollVotes'] ?? {});
      final userReactions = Map<String, String>.from(
        data['userReactions'] ?? {},
      );

      // Check if user has already voted
      if (userReactions.containsKey(userId)) {
        throw Exception('You have already voted on this poll');
      }

      // Update votes
      pollVotes[option] = (pollVotes[option] ?? 0) + 1;
      userReactions[userId] = option;

      tx.update(docRef, {
        'pollVotes': pollVotes,
        'userReactions': userReactions,
      });

      // Update local post data
      final postIndex = posts.indexWhere((post) => post.id == postId);
      if (postIndex != -1) {
        final updatedPost = posts[postIndex].copyWith(
          pollVotes: pollVotes,
          userReactions: userReactions,
        );
        posts[postIndex] = updatedPost;
      }
    });
  }

  /// Check if a user has already voted on a specific poll
  bool hasUserVoted(String postId, String userId) {
    final post = posts.firstWhere((post) => post.id == postId);
    return post.userReactions.containsKey(userId);
  }

  /// Get the user's vote for a specific poll
  String? getUserVote(String postId, String userId) {
    final post = posts.firstWhere((post) => post.id == postId);
    return post.userReactions[userId];
  }

  /// Refresh a specific post from Firestore
  Future<void> refreshPost(String postId) async {
    final nookId = Get.find<NookDataHomeController>().nookModel.value?.docID;
    if (nookId == null) return;

    try {
      final snapshot =
          await FirebaseFirestore.instance
              .collection('nook')
              .doc(nookId)
              .collection("Social Feeds Post")
              .doc(postId)
              .get();

      if (snapshot.exists) {
        final updatedPost = SocialFeedsPostModel.fromMap(snapshot.data()!);
        final postIndex = posts.indexWhere((post) => post.id == postId);
        if (postIndex != -1) {
          posts[postIndex] = updatedPost;
        }
      }
    } catch (e) {
      print('Error refreshing post: $e');
    }
  }

  /// Force cleanup of all resources
  void forceCleanup() {
    _postsSubscription?.cancel();
    _postsSubscription = null;
    // Clear all reactive variables to prevent memory leaks
    posts.clear();
    postLikes.clear();
    likeCounts.clear();
    commentCounts.clear();
    isDataLoading(false);
  }

  @override
  void onClose() {
    forceCleanup();
    super.onClose();
  }
}
