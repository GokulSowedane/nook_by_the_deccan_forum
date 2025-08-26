// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

class GetSupportFromAdminModel {
  final String id;
  final String userId;
  final String userEmail;
  final String userPhone;
  final String message;
  final DateTime createdAt;
  final String userName;
  final String userImage;
  final String userFcmToken;
  final String adminID;
  final String adminName;
  final String adminImage;
  final String adminEmail;
  final String adminPhone;
  final String adminFcmToken;
  final String replayMessage;
  final DateTime replayAt;
  final List<String> attachments;
  final String ticketId;
  GetSupportFromAdminModel({
    required this.id,
    required this.userId,
    required this.userEmail,
    required this.userPhone,
    required this.message,
    required this.createdAt,
    required this.userName,
    required this.userImage,
    required this.userFcmToken,
    required this.adminID,
    required this.adminName,
    required this.adminImage,
    required this.adminEmail,
    required this.adminPhone,
    required this.adminFcmToken,
    required this.replayMessage,
    required this.replayAt,
    required this.attachments,
    required this.ticketId,
  });

  GetSupportFromAdminModel copyWith({
    String? id,
    String? userId,
    String? userEmail,
    String? userPhone,
    String? message,
    DateTime? createdAt,
    String? userName,
    String? userImage,
    String? userFcmToken,
    String? adminID,
    String? adminName,
    String? adminImage,
    String? adminEmail,
    String? adminPhone,
    String? adminFcmToken,
    String? replayMessage,
    DateTime? replayAt,
    List<String>? attachments,
    String? ticketId,
  }) {
    return GetSupportFromAdminModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userEmail: userEmail ?? this.userEmail,
      userPhone: userPhone ?? this.userPhone,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
      userName: userName ?? this.userName,
      userImage: userImage ?? this.userImage,
      userFcmToken: userFcmToken ?? this.userFcmToken,
      adminID: adminID ?? this.adminID,
      adminName: adminName ?? this.adminName,
      adminImage: adminImage ?? this.adminImage,
      adminEmail: adminEmail ?? this.adminEmail,
      adminPhone: adminPhone ?? this.adminPhone,
      adminFcmToken: adminFcmToken ?? this.adminFcmToken,
      replayMessage: replayMessage ?? this.replayMessage,
      replayAt: replayAt ?? this.replayAt,
      attachments: attachments ?? this.attachments,
      ticketId: ticketId ?? this.ticketId,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'userId': userId,
      'userEmail': userEmail,
      'userPhone': userPhone,
      'message': message,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'userName': userName,
      'userImage': userImage,
      'userFcmToken': userFcmToken,
      'adminID': adminID,
      'adminName': adminName,
      'adminImage': adminImage,
      'adminEmail': adminEmail,
      'adminPhone': adminPhone,
      'adminFcmToken': adminFcmToken,
      'replayMessage': replayMessage,
      'replayAt': replayAt.millisecondsSinceEpoch,
      'attachments': attachments,
      'ticketId': ticketId,
    };
  }

  factory GetSupportFromAdminModel.fromMap(Map<String, dynamic> map) {
    return GetSupportFromAdminModel(
      id: map['id'] as String,
      userId: map['userId'] as String,
      userEmail: map['userEmail'] as String,
      userPhone: map['userPhone'] as String,
      message: map['message'] as String,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
      userName: map['userName'] as String,
      userImage: map['userImage'] as String,
      userFcmToken: map['userFcmToken'] as String,
      adminID: map['adminID'] as String,
      adminName: map['adminName'] as String,
      adminImage: map['adminImage'] as String,
      adminEmail: map['adminEmail'] as String,
      adminPhone: map['adminPhone'] as String,
      adminFcmToken: map['adminFcmToken'] as String,
      replayMessage: map['replayMessage'] as String,
      replayAt: DateTime.fromMillisecondsSinceEpoch(map['replayAt'] as int),
      attachments:
          (map['attachments'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      ticketId: map['ticketId'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory GetSupportFromAdminModel.fromJson(String source) =>
      GetSupportFromAdminModel.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'GetSupportFromAdminModel(id: $id, userId: $userId, userEmail: $userEmail, userPhone: $userPhone, message: $message, createdAt: $createdAt, userName: $userName, userImage: $userImage, userFcmToken: $userFcmToken, adminID: $adminID, adminName: $adminName, adminImage: $adminImage, adminEmail: $adminEmail, adminPhone: $adminPhone, adminFcmToken: $adminFcmToken, replayMessage: $replayMessage, replayAt: $replayAt, attachments: $attachments, ticketId: $ticketId)';
  }

  @override
  bool operator ==(covariant GetSupportFromAdminModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.userId == userId &&
        other.userEmail == userEmail &&
        other.userPhone == userPhone &&
        other.message == message &&
        other.createdAt == createdAt &&
        other.userName == userName &&
        other.userImage == userImage &&
        other.userFcmToken == userFcmToken &&
        other.adminID == adminID &&
        other.adminName == adminName &&
        other.adminImage == adminImage &&
        other.adminEmail == adminEmail &&
        other.adminPhone == adminPhone &&
        other.adminFcmToken == adminFcmToken &&
        other.replayMessage == replayMessage &&
        other.replayAt == replayAt &&
        listEquals(other.attachments, attachments) &&
        other.ticketId == ticketId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        userId.hashCode ^
        userEmail.hashCode ^
        userPhone.hashCode ^
        message.hashCode ^
        createdAt.hashCode ^
        userName.hashCode ^
        userImage.hashCode ^
        userFcmToken.hashCode ^
        adminID.hashCode ^
        adminName.hashCode ^
        adminImage.hashCode ^
        adminEmail.hashCode ^
        adminPhone.hashCode ^
        adminFcmToken.hashCode ^
        replayMessage.hashCode ^
        replayAt.hashCode ^
        attachments.hashCode ^
        ticketId.hashCode;
  }
}
