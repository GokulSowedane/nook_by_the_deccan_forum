import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_home/socal_feeds_post_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook_home/social_feeds_comment_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:video_player/video_player.dart';

class NookReelsPageController extends GetxController
    with WidgetsBindingObserver {
  final NookDataHomeController nookDataHomeController = Get.find();

  final PageController pageController = PageController();
  late TextEditingController commentTextController;

  final List<SocialFeedsPostModel> videoList = [];
  final List<VideoPlayerController> controllers = [];

  bool isLoading = true;
  final Map<String, bool> postLikes = {};
  final Map<String, int> likeCounts = {};
  final Map<String, List<SocialFeedsCommentModel>> commentsMap = {};
  bool isSendingComment = false;
  bool _hasShownNoMoreVideos = false;
  VoidCallback? _lastVideoEndListener;
  bool _hasShownNoMoreVideosOnScroll = false;

  @override
  void onInit() {
    super.onInit();
    commentTextController = TextEditingController();
    WidgetsBinding.instance.addObserver(this);
    fetchNookVideos();
  }

  Future<void> fetchNookVideos() async {
    try {
      isLoading = true;
      update();

      // Reset previous state to avoid duplicates on refresh
      for (var c in controllers) {
        try {
          await c.pause();
          await c.dispose();
        } catch (_) {}
      }
      controllers.clear();
      videoList.clear();
      postLikes.clear();
      likeCounts.clear();
      _hasShownNoMoreVideos = false;
      _hasShownNoMoreVideosOnScroll = false;

      final snapshot =
          await FirebaseFirestore.instance
              .collection('nook')
              .doc(nookDataHomeController.nookModel.value!.docID)
              .collection('videos')
              .orderBy('createdAt', descending: true)
              .get();

      for (var doc in snapshot.docs) {
        final videoModel = SocialFeedsPostModel.fromMap(doc.data());
        videoList.add(videoModel);

        final controller = VideoPlayerController.networkUrl(
          Uri.parse(videoModel.mediaUrl!),
        );
        await controller.initialize();
        controllers.add(controller);

        // preload like status
        final userId = FirebaseAuth.instance.currentUser!.uid;
        final userLiked = (videoModel.userReactions[userId] ?? '') == 'like';
        postLikes[videoModel.id] = userLiked;
        likeCounts[videoModel.id] = videoModel.reactions['like'] ?? 0;
      }

      if (controllers.isNotEmpty) {
        controllers.first.play();
        // Ensure we are at the first page after refresh
        if (pageController.hasClients) {
          try {
            pageController.jumpToPage(0);
          } catch (_) {}
        }
        _attachListenerToLastVideo();
      }

      isLoading = false;
      update();
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
      isLoading = false;
      update();
    }
  }

  void onPageChanged(int index) {
    for (int i = 0; i < controllers.length; i++) {
      if (i == index) {
        controllers[i].play();
      } else {
        controllers[i].pause();
      }
    }

    // If we're on the last video, ensure the end listener is attached
    if (index == controllers.length - 1) {
      _attachListenerToLastVideo();
      if (!_hasShownNoMoreVideosOnScroll) {
        _showNoMoreVideos();
        _hasShownNoMoreVideosOnScroll = true;
      }
    } else {
      _hasShownNoMoreVideos = false;
      _hasShownNoMoreVideosOnScroll = false;
    }
  }

  void onVideoTap(VideoPlayerController controller) {
    if (controller.value.isPlaying) {
      controller.pause();
    } else {
      controller.play();
    }
  }

  void pauseAllVideos() {
    for (var controller in controllers) {
      if (controller.value.isPlaying) {
        controller.pause();
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      pauseAllVideos();
    }
  }

  void _attachListenerToLastVideo() {
    if (controllers.isEmpty) return;

    // Remove previous listener if any
    final last = controllers.last;
    if (_lastVideoEndListener != null) {
      try {
        last.removeListener(_lastVideoEndListener!);
      } catch (_) {}
    }

    _lastVideoEndListener = () {
      final value = last.value;
      if (value.isInitialized &&
          !value.isPlaying &&
          value.position >= value.duration &&
          !_hasShownNoMoreVideos) {
        _showNoMoreVideos();
      }
    };

    last.addListener(_lastVideoEndListener!);
  }

  void _showNoMoreVideos() {
    _hasShownNoMoreVideos = true;
    final ctx = Get.context;
    if (ctx != null) {
      try {
        ScaffoldMessenger.of(ctx).showSnackBar(
          const SnackBar(
            content: Text('No more videos'),
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 2),
          ),
        );
        return;
      } catch (_) {}
    }
    try {
      Get.snackbar(
        'No more videos',
        'You have reached the end.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.black87,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
        margin: const EdgeInsets.all(12),
      );
    } catch (_) {
      Fluttertoast.showToast(
        msg: 'No more videos',
        gravity: ToastGravity.BOTTOM,
      );
    }
  }

  void toggleLike(SocialFeedsPostModel post) async {
    final postId = post.id;
    final nookId = nookDataHomeController.nookModel.value?.docID;
    final userId = FirebaseAuth.instance.currentUser!.uid;

    final docRef = FirebaseFirestore.instance
        .collection('nook')
        .doc(nookId)
        .collection('videos')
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

      postLikes[postId] = !alreadyLiked;
      likeCounts[postId] = currentReactions['like']!;
    });

    update();
  }

  Future<void> fetchComments(String postId) async {
    final nookId = nookDataHomeController.nookModel.value?.docID;
    if (nookId == null) return;

    final snapshot =
        await FirebaseFirestore.instance
            .collection("nook")
            .doc(nookId)
            .collection("videos")
            .doc(postId)
            .collection("comments")
            .orderBy("createdAt", descending: true)
            .get();

    final List<SocialFeedsCommentModel> comments =
        snapshot.docs
            .map(
              (doc) => SocialFeedsCommentModel.fromJson(doc.data(), id: doc.id),
            )
            .toList();

    commentsMap[postId] = comments;
    update();
  }

  void addComment(
    String userId,
    String username,
    String userImage,
    SocialFeedsPostModel postModel,
  ) async {
    if (isSendingComment) return; // 🚫 Prevent multiple taps

    final text = commentTextController.text.trim();
    isSendingComment = true; // ✅ Lock

    if (text.isEmpty) return;

    final nookId = Get.find<NookDataHomeController>().nookModel.value?.docID;
    if (nookId == null) return;

    final commentDoc =
        FirebaseFirestore.instance
            .collection("nook")
            .doc(nookId)
            .collection("videos")
            .doc(postModel.id)
            .collection("comments")
            .doc(); // Auto-generated ID

    final newComment = SocialFeedsCommentModel(
      userId: userId,
      username: username,
      userImage: userImage,
      text: text,
      createdAt: Timestamp.now(), // 🔥 using Firestore Timestamp
      likes: [],
      replies: [],
    );

    await commentDoc.set(newComment.toJson()).then((value) async {
      await FirebaseFirestore.instance
          .collection("nook")
          .doc(nookId)
          .collection("videos")
          .doc(postModel.id)
          .update({'comments': FieldValue.increment(1)});
    });

    commentTextController.clear();
    await fetchComments(postModel.id);
    isSendingComment = false; // ✅ Unlock

    update();
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    for (var controller in controllers) {
      controller.dispose();
    }
    pageController.dispose();
    super.onClose();
  }
}
