// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

class CommunityPostModel {
  final String id;
  final String userId;
  final String username;
  final String userImage;
  final String content;
  final String type;

  final int commentCount;
  final List<String> likes;
  final int likeCount;

  final DateTime createdAt;
  CommunityPostModel({
    required this.id,
    required this.userId,
    required this.username,
    required this.userImage,
    required this.content,
    required this.type,
    required this.commentCount,
    required this.likes,
    required this.likeCount,
    required this.createdAt,
  });

  CommunityPostModel copyWith({
    String? id,
    String? userId,
    String? username,
    String? userImage,
    String? content,
    String? type,
    int? commentCount,
    List<String>? likes,
    int? likeCount,
    DateTime? createdAt,
  }) {
    return CommunityPostModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      username: username ?? this.username,
      userImage: userImage ?? this.userImage,
      content: content ?? this.content,
      type: type ?? this.type,
      commentCount: commentCount ?? this.commentCount,
      likes: likes ?? this.likes,
      likeCount: likeCount ?? this.likeCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'userId': userId,
      'username': username,
      'userImage': userImage,
      'content': content,
      'type': type,
      'commentCount': commentCount,
      'likes': likes,
      'likeCount': likeCount,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }

  factory CommunityPostModel.fromMap(Map<String, dynamic> map) {
    return CommunityPostModel(
      id: map['id'] as String,
      userId: map['userId'] as String,
      username: map['username'] as String,
      userImage: map['userImage'] as String,
      content: map['content'] as String,
      type: map['type'] as String,
      commentCount: map['commentCount'] as int,
      likes: List<String>.from(map['likes'] ?? []),
      likeCount: map['likeCount'] as int,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
    );
  }

  String toJson() => json.encode(toMap());

  factory CommunityPostModel.fromJson(String source) =>
      CommunityPostModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'CommunityPostModel(id: $id, userId: $userId, username: $username, userImage: $userImage, content: $content, type: $type, commentCount: $commentCount, likes: $likes, likeCount: $likeCount, createdAt: $createdAt)';
  }

  @override
  bool operator ==(covariant CommunityPostModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.userId == userId &&
        other.username == username &&
        other.userImage == userImage &&
        other.content == content &&
        other.type == type &&
        other.commentCount == commentCount &&
        listEquals(other.likes, likes) &&
        other.likeCount == likeCount &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        userId.hashCode ^
        username.hashCode ^
        userImage.hashCode ^
        content.hashCode ^
        type.hashCode ^
        commentCount.hashCode ^
        likes.hashCode ^
        likeCount.hashCode ^
        createdAt.hashCode;
  }
}
