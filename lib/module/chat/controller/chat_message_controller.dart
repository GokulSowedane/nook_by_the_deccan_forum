import 'dart:async';

import 'package:firebase_database/firebase_database.dart';
import 'package:get/get.dart';
import 'package:nook_by_the_deccan_forum/data/models/chat/chat_message_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';
import 'package:nook_by_the_deccan_forum/module/user/controller/user_profile_controller.dart';

class ChatMessageController extends GetxController {
  final RxList<ChatMessageModel> chatList = <ChatMessageModel>[].obs;
  final RxString searchText = ''.obs;
  final RxList<UserProfileModel> nookUsers = <UserProfileModel>[].obs;
  final RxBool isLoadingNookUsers = false.obs;
  final RxString nookUserSearchQuery = ''.obs;
  final RxList<UserProfileModel> filteredNookUsers = <UserProfileModel>[].obs;

  // List of messages for the currently open chatroom
  final RxList<ChatMessageModel> currentMessages = <ChatMessageModel>[].obs;
  DatabaseReference? _messagesRef;
  StreamSubscription<DatabaseEvent>? _messagesSubscription;

  @override
  void onInit() {
    super.onInit();
    fetchChats();
    nookUserSearchQuery.listen((query) => filterNookUsers(query));
  }

  void fetchChats() {
    final dbRef = FirebaseDatabase.instance.ref('chats');
    dbRef.onValue.listen((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      if (data != null) {
        final List<ChatMessageModel> loadedChats = [];
        data.forEach((key, value) {
          final map = Map<String, dynamic>.from(value);
          map['id'] = key;
          loadedChats.add(ChatMessageModel.fromMap(map));
        });
        chatList.assignAll(loadedChats);
      } else {
        chatList.clear();
      }
    });
  }

  List<ChatMessageModel> get filteredChats {
    if (searchText.value.isEmpty) {
      return chatList;
    }
    return chatList
        .where(
          (chat) =>
              (chat.senderName.toLowerCase().contains(
                    searchText.value.toLowerCase(),
                  ) ||
                  chat.nookName.toLowerCase().contains(
                    searchText.value.toLowerCase(),
                  )),
        )
        .toList();
  }

  void setSearchText(String value) {
    searchText.value = value;
  }

  /// Fetch all user profiles in the nook given a list of user IDs
  Future<void> fetchNookUsers(List<String> userIds) async {
    isLoadingNookUsers.value = true;
    nookUsers.clear();
    try {
      final userProfileController = Get.find<UserProfileController>();
      final List<UserProfileModel> users = [];
      for (final uid in userIds) {
        final user = await userProfileController.loadSelectedUserProfile(
          uid: uid,
        );
        if (user != null) {
          users.add(user);
        }
      }
      nookUsers.assignAll(users);
      filterNookUsers(nookUserSearchQuery.value);
    } finally {
      isLoadingNookUsers.value = false;
    }
  }

  void filterNookUsers(String query) {
    final userProfileController = Get.find<UserProfileController>();
    final currentUser = userProfileController.userProfile.value;
    final users =
        nookUsers.where((u) => u.userUID != currentUser?.userUID).toList();
    if (query.isEmpty) {
      filteredNookUsers.assignAll(users);
    } else {
      filteredNookUsers.assignAll(
        users.where(
          (u) =>
              (u.firstName ?? '').toLowerCase().contains(query.toLowerCase()) ||
              (u.lastName ?? '').toLowerCase().contains(query.toLowerCase()) ||
              (u.emailId ?? '').toLowerCase().contains(query.toLowerCase()) ||
              (u.profession ?? '').toLowerCase().contains(query.toLowerCase()),
        ),
      );
    }
  }

  /// Create a new chatroom between the current user and the selected user
  Future<ChatMessageModel> createChatRoomWithUser(
    UserProfileModel otherUser,
    String nookId,
    String nookName,
  ) async {
    final userProfileController = Get.find<UserProfileController>();
    final currentUser = userProfileController.userProfile.value;
    if (currentUser == null || currentUser.userUID == null) {
      throw Exception('Current user not found');
    }

    // Generate a unique chatroom id (sorted by userUIDs to avoid duplicates)
    final List<String> userIds = [currentUser.userUID!, otherUser.userUID!];
    userIds.sort();
    final chatRoomId = userIds.join('_');

    final dbRef = FirebaseDatabase.instance.ref('chats/$chatRoomId');
    final now = DateTime.now();
    final chat = ChatMessageModel(
      id: chatRoomId,
      nookId: nookId,
      nookName: nookName,
      senderId: otherUser.userUID ?? '',
      senderName: '${otherUser.firstName ?? ''} ${otherUser.lastName ?? ''}',
      message: '',
      timestamp: now.millisecondsSinceEpoch,
      senderAvatarUrl: otherUser.userImageURL,
      isRead: true,
      lastMessage: '',
      unreadCount: 0,
      isOnline: false,
      lastMessageTime: now,
    );
    await dbRef.set(chat.toMap());
    return chat;
  }

  // Listen to messages for a given chatroom
  void listenToMessages(String chatRoomId) {
    _messagesRef?.onChildAdded.drain();
    _messagesSubscription?.cancel();
    currentMessages.clear();
    _messagesRef = FirebaseDatabase.instance.ref('chats/$chatRoomId/messages');
    _messagesSubscription = _messagesRef!.onValue.listen((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      if (data != null) {
        final List<ChatMessageModel> loaded = [];
        data.forEach((key, value) {
          final map = Map<String, dynamic>.from(value);
          map['id'] = key;
          loaded.add(ChatMessageModel.fromMap(map));
        });
        loaded.sort((a, b) => a.timestamp.compareTo(b.timestamp));
        currentMessages.assignAll(loaded);
      } else {
        currentMessages.clear();
      }
    });
  }

  // Stop listening to messages
  void stopListeningToMessages() {
    _messagesSubscription?.cancel();
    _messagesSubscription = null;
    _messagesRef = null;
    currentMessages.clear();
  }

  // Send a message to a chatroom
  Future<void> sendMessage({
    required String chatRoomId,
    required String message,
    required UserProfileModel sender,
    required String nookId,
    required String nookName,
  }) async {
    final now = DateTime.now();
    final msgRef =
        FirebaseDatabase.instance.ref('chats/$chatRoomId/messages').push();
    final msg = ChatMessageModel(
      id: msgRef.key!,
      nookId: nookId,
      nookName: nookName,
      senderId: sender.userUID ?? '',
      senderName: '${sender.firstName ?? ''} ${sender.lastName ?? ''}',
      message: message,
      timestamp: now.millisecondsSinceEpoch,
      senderAvatarUrl: sender.userImageURL,
      isRead: false,
      lastMessage: null,
      unreadCount: null,
      isOnline: false,
      lastMessageTime: now,
    );
    await msgRef.set(msg.toMap());
  }
}
