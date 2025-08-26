import 'dart:io';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/get_support_from_admin/get_support_from_admin_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/controller/nook_data_home_controller.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';
import 'package:uuid/uuid.dart';

class GetSupportFromAdminController extends GetxController {
  final userProfileController = Get.find<UserProfileController>();
  final nookDataHomeController = Get.find<NookDataHomeController>();

  RxList<GetSupportFromAdminModel> supportRequests =
      <GetSupportFromAdminModel>[].obs;
  RxBool isLoading = false.obs;

  /// Fetch all support requests for the current nook
  Future<void> fetchData() async {
    isLoading.value = true;
    final nookId = nookDataHomeController.nookModel.value?.docID;
    final userId = userProfileController.userProfile.value?.userUID;
    print(
      '[DEBUG] fetchData: nookId = '
      ' [32m$nookId [0m, userId =  [32m$userId [0m',
    );
    if (nookId == null || userId == null) {
      print('[DEBUG] fetchData: nookId or userId is null. Returning.');
      isLoading.value = false;
      return;
    }
    try {
      final snapshot =
          await FirebaseFirestore.instance
              .collection('nook')
              .doc(nookId)
              .collection('getSupportFromAdmin')
              .where('userId', isEqualTo: userId)
              .get();
      print(
        '[DEBUG] fetchData: fetched  [32m${snapshot.docs.length} [0m documents',
      );
      supportRequests.value =
          snapshot.docs
              .map((doc) => GetSupportFromAdminModel.fromMap(doc.data()))
              .toList();
    } catch (e) {
      print('[DEBUG] fetchData: error: $e');
      // Handle error
      supportRequests.clear();
    }
    isLoading.value = false;
  }

  /// Upload a new support request to Firestore
  Future<void> uploadData(GetSupportFromAdminModel model) async {
    final nookId = nookDataHomeController.nookModel.value?.docID;
    if (nookId == null) return;
    try {
      await FirebaseFirestore.instance
          .collection('nook')
          .doc(nookId)
          .collection('getSupportFromAdmin')
          .doc(model.id)
          .set(model.toMap());
      await fetchData();
    } catch (e) {
      // Handle error
    }
  }

  /// Upload attachments to Firebase Storage and return download URLs
  Future<List<String>> uploadAttachments(List<File> files) async {
    List<String> downloadUrls = [];
    for (final file in files) {
      final fileName = const Uuid().v4();
      final ref = FirebaseStorage.instance.ref().child(
        'support_attachments/$fileName.jpg',
      );
      final uploadTask = await ref.putFile(file);
      final url = await uploadTask.ref.getDownloadURL();
      downloadUrls.add(url);
    }
    return downloadUrls;
  }

  /// Submit a new support request (uploads attachments, builds model, uploads to Firestore)
  Future<void> submitSupportRequest({
    required UserProfileModel user,
    required UserProfileModel adminModel,
    required String message,
    required List<File> attachments,
    required DateTime createdAt,
    required void Function()? onSuccess,
    required void Function(Object error)? onError,
  }) async {
    try {
      // Generate a random 5-digit ticket ID
      final random = Random();
      final ticketId = (10000 + random.nextInt(90000)).toString();
      // Upload attachments and get download URLs
      final attachmentUrls = await uploadAttachments(attachments);
      final model = GetSupportFromAdminModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        userId: user.userUID ?? '',
        userEmail: user.emailId ?? '',
        userPhone: user.phoneNumber ?? '',
        message: message,
        createdAt: createdAt,
        userName: '${user.firstName ?? ''} ${user.lastName ?? ''}',
        userImage: user.userImageURL ?? '',
        userFcmToken: user.fcmToken ?? '',
        adminID: adminModel.userUID ?? '',
        adminName: '${adminModel.firstName ?? ''} ${adminModel.lastName ?? ''}',
        adminImage: adminModel.userImageURL ?? '',
        adminEmail: adminModel.emailId ?? '',
        adminPhone: adminModel.phoneNumber ?? '',
        adminFcmToken: adminModel.fcmToken ?? '',
        replayMessage: '',
        replayAt: DateTime.now(),
        attachments: attachmentUrls,
        ticketId: ticketId,
      );
      await uploadData(model);
      if (onSuccess != null) onSuccess();
    } catch (e) {
      if (onError != null) onError(e);
    }
  }

  /// Helper to get current user data
  get currentUser => userProfileController.userProfile.value;

  /// Helper to get current nook data
  get currentNook => nookDataHomeController.nookModel.value;
}
