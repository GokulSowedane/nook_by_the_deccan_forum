// models/social_feed_post.dart
import 'package:cloud_firestore/cloud_firestore.dart';

enum PostType { image, youtube, web, video, poll, text }

enum ReactionType { like, haha, love, sad, wow }

class SocialFeedsPostModel {
  final String id;
  final String userId;
  final String username;
  final String userImage;
  final String content;
  final PostType type;
  final String? mediaUrl;
  final List<String>? pollOptions;
  final Map<String, int>? pollVotes;

  final int comments;
  final Timestamp createdAt;

  /// Reactions: {reactionType: count}
  Map<String, int> reactions;

  /// Liked users: {userId: reactionType}
  Map<String, String> userReactions;

  SocialFeedsPostModel({
    required this.id,
    required this.userId,
    required this.username,
    required this.userImage,
    required this.content,
    required this.type,
    this.mediaUrl,
    this.pollOptions,
    this.pollVotes,
    this.reactions = const {},
    this.userReactions = const {},
    this.comments = 0,
    Timestamp? createdAt,
  }) : createdAt = createdAt ?? Timestamp.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'username': username,
      'userImage': userImage,
      'content': content,
      'type': type.name,
      'mediaUrl': mediaUrl,
      'pollOptions': pollOptions,
      'pollVotes': pollVotes,
      'reactions': reactions,
      'userReactions': userReactions,
      'comments': comments,
      'createdAt': createdAt,
    };
  }

  factory SocialFeedsPostModel.fromMap(Map<String, dynamic> map) {
    return SocialFeedsPostModel(
      id: map['id'],
      userId: map['userId'],
      username: map['username'],
      userImage: map['userImage'],
      content: map['content'],
      type: PostType.values.firstWhere((e) => e.name == map['type']),
      mediaUrl: map['mediaUrl'],
      pollOptions: List<String>.from(map['pollOptions'] ?? []),
      pollVotes: Map<String, int>.from(map['pollVotes'] ?? {}),
      reactions: Map<String, int>.from(map['reactions'] ?? {}),
      userReactions: Map<String, String>.from(map['userReactions'] ?? {}),
      comments: map['comments'] ?? 0,
      createdAt: map['createdAt'],
    );
  }

  /// Create a copy of this model with updated fields
  SocialFeedsPostModel copyWith({
    String? id,
    String? userId,
    String? username,
    String? userImage,
    String? content,
    PostType? type,
    String? mediaUrl,
    List<String>? pollOptions,
    Map<String, int>? pollVotes,
    Map<String, int>? reactions,
    Map<String, String>? userReactions,
    int? comments,
    Timestamp? createdAt,
  }) {
    return SocialFeedsPostModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      username: username ?? this.username,
      userImage: userImage ?? this.userImage,
      content: content ?? this.content,
      type: type ?? this.type,
      mediaUrl: mediaUrl ?? this.mediaUrl,
      pollOptions: pollOptions ?? this.pollOptions,
      pollVotes: pollVotes ?? this.pollVotes,
      reactions: reactions ?? this.reactions,
      userReactions: userReactions ?? this.userReactions,
      comments: comments ?? this.comments,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
