class CommentModel {
  final String id;
  final String postId;
  final String userId;
  final String commentText;
  final DateTime createdAt;
  final String userName;
  final String userImage;
  final List<String> likes;
  final List<String> replies;

  CommentModel({
    required this.id,
    required this.postId,
    required this.userId,
    required this.commentText,
    required this.createdAt,
    required this.userName,
    required this.userImage,
    required this.likes,
    required this.replies,
  });

  factory CommentModel.fromJson(Map<String, dynamic> json) {
    return CommentModel(
      id: json['id'],
      postId: json['postId'],
      userId: json['userId'],
      commentText: json['commentText'],
      createdAt: json['createdAt'],
      userName: json['userName'],
      userImage: json['userImage'],
      likes: List<String>.from(json['likes']),
      replies: List<String>.from(json['replies']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'postId': postId,
      'userId': userId,
      'commentText': commentText,
      'createdAt': createdAt,
      'userName': userName,
      'userImage': userImage,
      'likes': likes,
      'replies': replies,
    };
  }
}
