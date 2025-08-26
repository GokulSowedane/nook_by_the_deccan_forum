import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/ask_for_help/ask_for_support_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/industry_professional/industry_professional_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/professional_chat/professional_chat_model.dart';
import 'package:nook_by_the_deccan_forum/module/firebase_services/fcm_notification_sender_service.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/ask_for_support/controller/ask_for_professional_support_controller.dart';

class IndustryProfessionalChatController extends GetxController {
  final List<ProfessionalChatModel> messages = <ProfessionalChatModel>[].obs;
  final TextEditingController messageController = TextEditingController();
  final RxBool chatClosed = false.obs;
  final RxBool showReviewDialog = false.obs;
  final RxBool isLoading = true.obs;

  late DatabaseReference messagesRef;
  Stream<DatabaseEvent>? messagesStream;

  final FcmNotificationSenderService fcmService =
      FcmNotificationSenderService();

  // Professional details
  final RxString proName = ''.obs;
  final RxString proDesignation = ''.obs;
  final RxString proAvatarUrl = ''.obs;
  final RxDouble proHourlyRate = 0.0.obs;
  final RxString proFcmToken = ''.obs;
  final RxString userFcmToken = ''.obs;

  // Support request details
  final Rx<AskForSupportModel?> supportRequest = Rx<AskForSupportModel?>(null);

  // Page parameters
  late String supportRequestId;
  late String nookId;
  late String userId;
  late String userName;
  String? userAvatarUrl;
  late bool isProfessional;

  AskForProfessionalSupportController get askForSupportController {
    if (!Get.isRegistered<AskForProfessionalSupportController>()) {
      Get.put<AskForProfessionalSupportController>(
        AskForProfessionalSupportController(),
      );
    }
    return Get.find<AskForProfessionalSupportController>();
  }

  @override
  void onInit() {
    super.onInit();
    print('IndustryProfessionalChatController initialized');
  }

  void initializeChat({
    required String supportRequestId,
    required String nookId,
    required String userId,
    required String userName,
    String? userAvatarUrl,
    required bool isProfessional,
  }) {
    this.supportRequestId = supportRequestId;
    this.nookId = nookId;
    this.userId = userId;
    this.userName = userName;
    this.userAvatarUrl = userAvatarUrl;
    this.isProfessional = isProfessional;

    print('Chat initialized - isProfessional: $isProfessional');
    print('Support Request ID: $supportRequestId');
    print('User ID: $userId');
    print('User Name: $userName');

    messagesRef = FirebaseDatabase.instance.ref(
      'professional_chats/$supportRequestId/messages',
    );

    listenToMessages();
    _initializeData();
  }

  Future<void> _initializeData() async {
    await loadSupportRequestDetails();
    await loadFcmTokens();
    isLoading.value = false;
  }

  Future<void> loadSupportRequestDetails() async {
    try {
      print('Loading support request details...');
      final doc =
          await FirebaseFirestore.instance
              .collection('nook')
              .doc(nookId)
              .collection('askForProfessionalSupport')
              .doc(supportRequestId)
              .get();

      if (doc.exists) {
        final data = doc.data()!;
        data['id'] = doc.id;
        supportRequest.value = AskForSupportModel.fromMap(data);

        print('Support request loaded:');
        print(
          '- Assigned Professional ID: ${supportRequest.value!.assinedProfessionalId}',
        );
        print(
          '- Assigned Professional Name: ${supportRequest.value!.assinedProfessionalName}',
        );
        print('- User Name: ${supportRequest.value!.userName}');

        // Update professional details from support request
        if (supportRequest.value!.assinedProfessionalName != null) {
          proName.value = supportRequest.value!.assinedProfessionalName!;
          print('Set professional name from support request: ${proName.value}');
        }
        if (supportRequest.value!.assinedProfessionalFcmToken != null) {
          proFcmToken.value =
              supportRequest.value!.assinedProfessionalFcmToken!;
          print(
            'Loaded professional FCM token: ${proFcmToken.value.substring(0, 20)}...',
          );
        }

        // Get user FCM token
        userFcmToken.value = supportRequest.value!.userFcmToken;
        print(
          'Loaded user FCM token: ${userFcmToken.value.substring(0, 20)}...',
        );
      } else {
        print('Support request document does not exist');
      }
    } catch (e) {
      print('Error loading support request details: $e');
    }
  }

  Future<void> loadFcmTokens() async {
    try {
      print('Loading FCM tokens and professional details...');

      // Load professional details from industry professionals collection
      if (supportRequest.value?.assinedProfessionalId != null) {
        print(
          'Professional ID found: ${supportRequest.value!.assinedProfessionalId}',
        );
        final proDoc =
            await FirebaseFirestore.instance
                .collection('nook')
                .doc(nookId)
                .collection('industry Professionals')
                .doc(supportRequest.value!.assinedProfessionalId)
                .get();

        if (proDoc.exists) {
          print('Professional document found');
          final proData = proDoc.data()!;
          final professional = IndustryProfessionalModel.fromJson({
            'id': proDoc.id,
            ...proData,
          });

          // Update professional details
          proFcmToken.value = professional.fcmToken;
          proName.value = professional.fullName;
          proDesignation.value = professional.designation;
          proHourlyRate.value = professional.hourlyRate;
          if (professional.profilePictureUrl != null) {
            proAvatarUrl.value = professional.profilePictureUrl!;
          }

          print(
            'Loaded professional details from industry professionals collection',
          );
          print('Professional name: ${proName.value}');
          print('Professional designation: ${proDesignation.value}');
          print('Professional hourly rate: ${proHourlyRate.value}');
          print(
            'Professional FCM token: ${proFcmToken.value.substring(0, 20)}...',
          );
        } else {
          print('Professional document does not exist');
        }
      } else {
        print('No professional ID found in support request');
      }

      // Load user FCM token if not already loaded
      if (userFcmToken.value.isEmpty) {
        final userDoc =
            await FirebaseFirestore.instance
                .collection('users')
                .doc(userId)
                .get();

        if (userDoc.exists) {
          final userData = userDoc.data()!;
          userFcmToken.value = userData['fcmToken'] ?? '';
          print(
            'Loaded user FCM token from users collection: ${userFcmToken.value.substring(0, 20)}...',
          );
        }
      }
    } catch (e) {
      print('Error loading FCM tokens: $e');
    }
  }

  void listenToMessages() {
    messagesStream = messagesRef.onValue;
    messagesStream!.listen((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      if (data != null) {
        final List<ProfessionalChatModel> loaded = [];
        data.forEach((key, value) {
          final map = Map<String, dynamic>.from(value);
          map['id'] = key;
          loaded.add(ProfessionalChatModel.fromMap(map));
        });
        loaded.sort((a, b) => b.timestamp.compareTo(a.timestamp));
        messages.clear();
        messages.addAll(loaded);
      } else {
        messages.clear();
      }
    });
  }

  Future<void> sendMessage() async {
    final text = messageController.text.trim();
    if (text.isEmpty || chatClosed.value) return;

    final now = DateTime.now();
    final msgRef = messagesRef.push();
    final msg = ProfessionalChatModel(
      id: msgRef.key!,
      nookId: nookId,
      nookName: '', // Add if you have it
      senderId: userId,
      senderName: userName,
      message: text,
      timestamp: now.millisecondsSinceEpoch,
      senderAvatarUrl: userAvatarUrl,
      isRead: false,
      lastMessage: null,
      unreadCount: null,
      isOnline: false,
      lastMessageTime: now,
    );

    await msgRef.set(msg.toMap());
    messageController.clear();

    // Send FCM notification
    await sendFcmNotification(text);
  }

  Future<void> sendFcmNotification(String message) async {
    try {
      print('Attempting to send FCM notification...');
      print('Current user is professional: $isProfessional');
      print(
        'User FCM token: ${userFcmToken.value.isNotEmpty ? "${userFcmToken.value.substring(0, 20)}..." : "empty"}',
      );
      print(
        'Professional FCM token: ${proFcmToken.value.isNotEmpty ? "${proFcmToken.value.substring(0, 20)}..." : "empty"}',
      );

      if (isProfessional) {
        // If current user is professional, send notification to user
        if (userFcmToken.value.isNotEmpty) {
          print('Sending notification from professional to user');
          final success = await fcmService.sendProfessionalChatNotification(
            recipientFcmToken: userFcmToken.value,
            senderName: userName,
            message: message,
            supportRequestId: supportRequestId,
            nookId: nookId,
            senderId: userId,
            senderAvatarUrl: userAvatarUrl,
          );
          print('FCM notification result: $success');
        } else {
          print('User FCM token is empty, cannot send notification');
        }
      } else {
        // If current user is user, send notification to professional
        if (proFcmToken.value.isNotEmpty) {
          print('Sending notification from user to professional');
          final success = await fcmService.sendProfessionalChatNotification(
            recipientFcmToken: proFcmToken.value,
            senderName: userName,
            message: message,
            supportRequestId: supportRequestId,
            nookId: nookId,
            senderId: userId,
            senderAvatarUrl: userAvatarUrl,
          );
          print('FCM notification result: $success');
        } else {
          print('Professional FCM token is empty, cannot send notification');
        }
      }
    } catch (e) {
      print('Error sending FCM notification: $e');
    }
  }

  Future<void> closeChat() async {
    try {
      print('Closing chat...');
      print('Support Request ID: $supportRequestId');
      print('Nook ID: $nookId');
      print('User ID: $userId');
      print('Is Professional: $isProfessional');

      // Update local state
      chatClosed.value = true;
      if (!isProfessional) {
        showReviewDialog.value = true;
      }

      // Update support request status in Firestore using the correct nookId
      await _updateSupportRequestStatusDirectly();

      // Update the support request document with closure details
      await _updateSupportRequestWithClosureDetails();

      // Add a system message to the chat indicating closure
      await _addChatClosureMessage();

      // Update chat metadata in Realtime Database
      await _updateChatMetadata();

      print('Chat closed successfully');

      Get.snackbar(
        'Success',
        'Chat closed successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      print('Error closing chat: $e');
      // Revert local state if database update fails
      chatClosed.value = false;
      if (!isProfessional) {
        showReviewDialog.value = false;
      }
      Get.snackbar(
        'Error',
        'Failed to close chat. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> _updateSupportRequestStatusDirectly() async {
    try {
      print('Updating support request status directly...');
      print('Path: nook/$nookId/askForProfessionalSupport/$supportRequestId');

      await FirebaseFirestore.instance
          .collection('nook')
          .doc(nookId)
          .collection('askForProfessionalSupport')
          .doc(supportRequestId)
          .update({
            'chatStatus': 'completed',
            'lastUpdated': DateTime.now().millisecondsSinceEpoch,
          });

      print('Support request status updated successfully');
    } catch (e) {
      print('Error updating support request status: $e');
      rethrow;
    }
  }

  Future<void> _updateSupportRequestWithClosureDetails() async {
    try {
      final now = DateTime.now();
      final closureData = {
        'chatStatus': 'completed',
        'closedAt': now.millisecondsSinceEpoch,
        'closedBy': userId,
        'closedByType': isProfessional ? 'professional' : 'user',
        'lastActivity': now.millisecondsSinceEpoch,
        'lastUpdated': now.millisecondsSinceEpoch,
        // Update professional status when chat is closed
        'assinedProfessionalStatus': 'completed',
      };

      await FirebaseFirestore.instance
          .collection('nook')
          .doc(nookId)
          .collection('askForProfessionalSupport')
          .doc(supportRequestId)
          .update(closureData);

      print('Support request updated with closure details');
      print('Updated assinedProfessionalStatus to: completed');
    } catch (e) {
      print('Error updating support request with closure details: $e');
      rethrow;
    }
  }

  Future<void> _addChatClosureMessage() async {
    try {
      final now = DateTime.now();
      final closureMessage = ProfessionalChatModel(
        id: 'system_${now.millisecondsSinceEpoch}',
        nookId: nookId,
        nookName: '',
        senderId: 'system',
        senderName: 'System',
        message:
            isProfessional
                ? 'Support session closed by professional'
                : 'Support session closed by user',
        timestamp: now.millisecondsSinceEpoch,
        senderAvatarUrl: null,
        isRead: false,
        lastMessage: null,
        unreadCount: null,
        isOnline: false,
        lastMessageTime: now,
      );

      await messagesRef
          .child('system_${now.millisecondsSinceEpoch}')
          .set(closureMessage.toMap());
      print('Chat closure message added');
    } catch (e) {
      print('Error adding chat closure message: $e');
      // Don't throw here as this is not critical
    }
  }

  Future<void> _updateChatMetadata() async {
    try {
      final now = DateTime.now();
      final metadata = {
        'status': 'closed',
        'closedAt': now.millisecondsSinceEpoch,
        'closedBy': userId,
        'closedByType': isProfessional ? 'professional' : 'user',
        'lastMessageTime': now.millisecondsSinceEpoch,
        'totalMessages': messages.length,
      };

      await FirebaseDatabase.instance
          .ref('professional_chats/$supportRequestId')
          .update(metadata);

      print('Chat metadata updated');
    } catch (e) {
      print('Error updating chat metadata: $e');
      // Don't throw here as this is not critical
    }
  }

  Future<void> submitReview(double rating, String review) async {
    try {
      print('Submitting review...');

      // Save review to Firestore
      await _saveReviewToDatabase(rating, review);

      // Update support request with review information
      await _updateSupportRequestWithReview(rating, review);

      // Hide review dialog
      showReviewDialog.value = false;

      Get.snackbar(
        'Success',
        'Thank you for your review!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      print('Review submitted successfully');
    } catch (e) {
      print('Error submitting review: $e');
      Get.snackbar(
        'Error',
        'Failed to submit review. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> _saveReviewToDatabase(double rating, String review) async {
    try {
      final now = DateTime.now();
      final reviewData = {
        'supportRequestId': supportRequestId,
        'nookId': nookId,
        'professionalId': supportRequest.value?.assinedProfessionalId,
        'professionalName': supportRequest.value?.assinedProfessionalName,
        'userId': userId,
        'userName': userName,
        'rating': rating,
        'review': review,
        'reviewedAt': now.millisecondsSinceEpoch,
        'reviewedBy': userId,
      };

      // Save to reviews collection
      await FirebaseFirestore.instance
          .collection('nook')
          .doc(nookId)
          .collection('professionalReviews')
          .add(reviewData);

      print('Review saved to database');
    } catch (e) {
      print('Error saving review to database: $e');
      rethrow;
    }
  }

  Future<void> _updateSupportRequestWithReview(
    double rating,
    String review,
  ) async {
    try {
      final reviewData = {
        'hasReview': true,
        'reviewRating': rating,
        'reviewText': review,
        'reviewedAt': DateTime.now().millisecondsSinceEpoch,
      };

      await FirebaseFirestore.instance
          .collection('nook')
          .doc(nookId)
          .collection('askForProfessionalSupport')
          .doc(supportRequestId)
          .update(reviewData);

      print('Support request updated with review');
    } catch (e) {
      print('Error updating support request with review: $e');
      rethrow;
    }
  }

  String formatTimestamp(int timestamp) {
    final dt = DateTime.fromMillisecondsSinceEpoch(timestamp);
    final now = DateTime.now();
    if (now.difference(dt).inDays == 0) {
      return "${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
    } else {
      return "${dt.day}/${dt.month}/${dt.year}";
    }
  }

  // Method to check current chat status in Firestore
  Future<void> checkChatStatus() async {
    try {
      print('Checking chat status...');
      print('Path: nook/$nookId/askForProfessionalSupport/$supportRequestId');

      final doc =
          await FirebaseFirestore.instance
              .collection('nook')
              .doc(nookId)
              .collection('askForProfessionalSupport')
              .doc(supportRequestId)
              .get();

      if (doc.exists) {
        final data = doc.data()!;
        print('Current chat status: ${data['chatStatus']}');
        print('Document data: $data');
      } else {
        print('Document does not exist');
      }
    } catch (e) {
      print('Error checking chat status: $e');
    }
  }

  // Method to check Realtime Database chat data
  Future<void> checkRealtimeDatabase() async {
    try {
      print('Checking Realtime Database...');
      print('Path: professional_chats/$supportRequestId');

      final snapshot =
          await FirebaseDatabase.instance
              .ref('professional_chats/$supportRequestId')
              .get();

      if (snapshot.exists) {
        final data = snapshot.value;
        print('Realtime Database data: $data');
      } else {
        print('Realtime Database document does not exist');
      }
    } catch (e) {
      print('Error checking Realtime Database: $e');
    }
  }

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }
}
