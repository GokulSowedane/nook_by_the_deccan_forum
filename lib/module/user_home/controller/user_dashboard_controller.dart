import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/join_request/join_request_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/nook/nook_model.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

class UserDashboardController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String? userId = FirebaseAuth.instance.currentUser?.uid;
  late UserProfileController userProfileController;

  RxList<NookModel> yourNooks = <NookModel>[].obs;
  RxList<NookModel> allNooks = <NookModel>[].obs;
  RxString tab = 'your'.obs;
  RxString searchQuery = ''.obs;
  RxBool ispageloadig = true.obs;
  DocumentSnapshot? lastDocYour;
  DocumentSnapshot? lastDocAll;

  final int limit = 20;
  RxSet<String> sentRequests = <String>{}.obs;

  Future<void> sendJoinRequest(NookModel nook) async {
    try {
      final userUID = FirebaseAuth.instance.currentUser!.uid;
      final firebaseDocRef =
          FirebaseFirestore.instance.collection('join_requests').doc();
      JoinRequestModel model = JoinRequestModel(
        docID: firebaseDocRef.id,
        nookID: nook.docID,
        nookLogoImageURL: nook.nookProfileImage,
        nookName: nook.nookName,
        userUID: userUID,
        userName:
            '${userProfileController.userProfile.value!.firstName} ${userProfileController.userProfile.value!.lastName}',
        userEmail: FirebaseAuth.instance.currentUser!.email ?? '',
        status: 'pending',
        userImageURL: userProfileController.userProfile.value!.userImageURL!,
      );

      await firebaseDocRef.set(model.toMap());

      sentRequests.add(nook.docID);
    } catch (e) {
      log('Error sending join request: $e');
    }
  }

  Future<void> fetchSentRequests() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final snapshot =
        await FirebaseFirestore.instance
            .collection('join_requests')
            .where('userUID', isEqualTo: uid)
            .get();

    // ignore: invalid_use_of_protected_member
    sentRequests.value =
        snapshot.docs.map((doc) => doc['nookID'] as String).toSet();
  }

  @override
  void onInit() {
    userProfileController = Get.find<UserProfileController>();
    fetchSentRequests();
    fetchInitialNooks();
    super.onInit();
  }

  void fetchInitialNooks() async {
    ispageloadig(true);
    // UserProfileController is already initialized in GlobalBindings
    // To bind live updates for a specific user (usually after login)

    await fetchYourNooks();
    await fetchAllNooks();
    ispageloadig(false);
  }

  /// ✅ Fetch Nooks where current user is a member
  Future<void> fetchYourNooks() async {
    if (userId == null) {
      // No authenticated user; nothing to fetch
      yourNooks.value = [];
      return;
    }
    final query =
        await _firestore
            .collection(
              'nook',
            ) // Make sure your Firestore collection is named 'nooks'
            .where('users', arrayContains: userId)
            .limit(limit)
            .get();

    lastDocYour = query.docs.isNotEmpty ? query.docs.last : null;
    yourNooks.value =
        query.docs.map((doc) => NookModel.fromMap(doc.data())).toList();
  }

  /// ✅ Fetch Nooks where current user is NOT a member
  Future<void> fetchAllNooks() async {
    try {
      // First, fetch the user's nooks to exclude them
      yourNooks.map((n) => n.docID).toList();

      // If no user nooks yet, fetch first page without exclusion
      final query = await _firestore.collection('nook').limit(limit).get();

      final filteredDocs =
          query.docs.where((doc) {
            final users = List<String>.from(doc['users'] ?? []);
            if (userId == null) return true;
            return !users.contains(userId);
          }).toList();

      lastDocAll = filteredDocs.isNotEmpty ? filteredDocs.last : null;

      allNooks.value =
          filteredDocs.map((doc) => NookModel.fromMap(doc.data())).toList();
    } catch (e) {
      log("Error in fetchAllNooks: $e");
    }
  }

  /// ✅ Load More Nooks created/joined by user
  void loadMoreYourNooks() async {
    if (lastDocYour == null || userId == null) return;

    final query =
        await _firestore
            .collection('nook')
            .where('users', arrayContains: userId)
            .startAfterDocument(lastDocYour!)
            .limit(limit)
            .get();

    if (query.docs.isNotEmpty) {
      lastDocYour = query.docs.last;
      yourNooks.addAll(
        query.docs.map((doc) => NookModel.fromMap(doc.data())).toList(),
      );
    }
  }

  /// ✅ Load More public/all nooks excluding user
  void loadMoreAllNooks() async {
    if (lastDocAll == null) return;

    try {
      final query =
          await _firestore
              .collection('nook')
              .startAfterDocument(lastDocAll!)
              .limit(limit)
              .get();

      final filteredDocs =
          query.docs.where((doc) {
            final users = List<String>.from(doc['users'] ?? []);
            if (userId == null) return true;
            return !users.contains(userId);
          }).toList();

      if (filteredDocs.isNotEmpty) {
        lastDocAll = filteredDocs.last;
        allNooks.addAll(
          filteredDocs.map((doc) => NookModel.fromMap(doc.data())).toList(),
        );
      }
    } catch (e) {
      log("Error in loadMoreAllNooks: $e");
    }
  }
}
