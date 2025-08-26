// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ProfessionalChatModel {
  final String id;
  final String nookId;
  final String nookName;
  final String senderId;
  final String senderName;
  final String message;
  final int timestamp;
  final String? senderAvatarUrl;
  final bool isRead;
  final String? lastMessage;
  final int? unreadCount;
  final bool isOnline;
  final DateTime lastMessageTime;
  ProfessionalChatModel({
    required this.id,
    required this.nookId,
    required this.nookName,
    required this.senderId,
    required this.senderName,
    required this.message,
    required this.timestamp,
    this.senderAvatarUrl,
    required this.isRead,
    this.lastMessage,
    this.unreadCount,
    required this.isOnline,
    required this.lastMessageTime,
  });

  ProfessionalChatModel copyWith({
    String? id,
    String? nookId,
    String? nookName,
    String? senderId,
    String? senderName,
    String? message,
    int? timestamp,
    String? senderAvatarUrl,
    bool? isRead,
    String? lastMessage,
    int? unreadCount,
    bool? isOnline,
    DateTime? lastMessageTime,
  }) {
    return ProfessionalChatModel(
      id: id ?? this.id,
      nookId: nookId ?? this.nookId,
      nookName: nookName ?? this.nookName,
      senderId: senderId ?? this.senderId,
      senderName: senderName ?? this.senderName,
      message: message ?? this.message,
      timestamp: timestamp ?? this.timestamp,
      senderAvatarUrl: senderAvatarUrl ?? this.senderAvatarUrl,
      isRead: isRead ?? this.isRead,
      lastMessage: lastMessage ?? this.lastMessage,
      unreadCount: unreadCount ?? this.unreadCount,
      isOnline: isOnline ?? this.isOnline,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'nookId': nookId,
      'nookName': nookName,
      'senderId': senderId,
      'senderName': senderName,
      'message': message,
      'timestamp': timestamp,
      'senderAvatarUrl': senderAvatarUrl,
      'isRead': isRead,
      'lastMessage': lastMessage,
      'unreadCount': unreadCount,
      'isOnline': isOnline,
      'lastMessageTime': lastMessageTime.millisecondsSinceEpoch,
    };
  }

  factory ProfessionalChatModel.fromMap(Map<String, dynamic> map) {
    return ProfessionalChatModel(
      id: map['id'] as String,
      nookId: map['nookId'] as String,
      nookName: map['nookName'] as String,
      senderId: map['senderId'] as String,
      senderName: map['senderName'] as String,
      message: map['message'] as String,
      timestamp: map['timestamp'] as int,
      senderAvatarUrl:
          map['senderAvatarUrl'] != null
              ? map['senderAvatarUrl'] as String
              : null,
      isRead: map['isRead'] as bool,
      lastMessage:
          map['lastMessage'] != null ? map['lastMessage'] as String : null,
      unreadCount:
          map['unreadCount'] != null ? map['unreadCount'] as int : null,
      isOnline: map['isOnline'] as bool,
      lastMessageTime: DateTime.fromMillisecondsSinceEpoch(
        map['lastMessageTime'] as int,
      ),
    );
  }

  String toJson() => json.encode(toMap());

  factory ProfessionalChatModel.fromJson(String source) =>
      ProfessionalChatModel.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'ProfessionalChatModel(id: $id, nookId: $nookId, nookName: $nookName, senderId: $senderId, senderName: $senderName, message: $message, timestamp: $timestamp, senderAvatarUrl: $senderAvatarUrl, isRead: $isRead, lastMessage: $lastMessage, unreadCount: $unreadCount, isOnline: $isOnline, lastMessageTime: $lastMessageTime)';
  }

  @override
  bool operator ==(covariant ProfessionalChatModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.nookId == nookId &&
        other.nookName == nookName &&
        other.senderId == senderId &&
        other.senderName == senderName &&
        other.message == message &&
        other.timestamp == timestamp &&
        other.senderAvatarUrl == senderAvatarUrl &&
        other.isRead == isRead &&
        other.lastMessage == lastMessage &&
        other.unreadCount == unreadCount &&
        other.isOnline == isOnline &&
        other.lastMessageTime == lastMessageTime;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        nookId.hashCode ^
        nookName.hashCode ^
        senderId.hashCode ^
        senderName.hashCode ^
        message.hashCode ^
        timestamp.hashCode ^
        senderAvatarUrl.hashCode ^
        isRead.hashCode ^
        lastMessage.hashCode ^
        unreadCount.hashCode ^
        isOnline.hashCode ^
        lastMessageTime.hashCode;
  }
}
