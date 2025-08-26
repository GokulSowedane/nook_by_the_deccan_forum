import 'package:cloud_firestore/cloud_firestore.dart';

class SocialFeedsCommentModel {
  final String? id;
  final String userId;
  final String username;
  final String userImage;
  final String text;
  final Timestamp createdAt;
  final List<String> likes;
  final List<SocialFeedsCommentModel> replies;

  SocialFeedsCommentModel({
    this.id,
    required this.userId,
    required this.username,
    required this.userImage,
    required this.text,
    required this.createdAt,
    List<String>? likes,
    List<SocialFeedsCommentModel>? replies,
  }) : likes = likes ?? [],
       replies = replies ?? [];

  factory SocialFeedsCommentModel.fromJson(
    Map<String, dynamic> json, {
    String? id,
  }) {
    return SocialFeedsCommentModel(
      id: id,
      userId: json['userId'] as String,
      username: json['username'] as String,
      userImage: json['userImage'] as String,
      text: json['text'] as String,
      createdAt: json['createdAt'] as Timestamp,
      likes: List<String>.from(json['likes'] ?? []),
      replies:
          json['replies'] != null
              ? (json['replies'] as List)
                  .map((e) => SocialFeedsCommentModel.fromJson(e))
                  .toList()
              : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'username': username,
      'userImage': userImage,
      'text': text,
      'createdAt': createdAt,
      'likes': likes,
      'replies': replies.map((e) => e.toJson()).toList(),
    };
  }
}
