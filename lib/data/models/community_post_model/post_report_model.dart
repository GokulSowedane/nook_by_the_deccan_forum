// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class PostReportModel {
  final String id;
  final String userId;
  final String reporterName;
  final String reporterImage;
  final String postId;
  final String postContent;
  final String postAuthorName;
  final String postAuthorId;
  final String reason;
  final String? additionalInfo;
  final String status; // 'pending', 'reviewed', 'resolved', 'dismissed'
  final String?
  adminAction; // 'warn_user', 'delete_post', 'ban_user', 'no_action'
  final String? adminNotes;
  final DateTime reportedAt;
  final DateTime? reviewedAt;
  final String? reviewedBy;

  PostReportModel({
    required this.id,
    required this.userId,
    required this.reporterName,
    required this.reporterImage,
    required this.postId,
    required this.postContent,
    required this.postAuthorName,
    required this.postAuthorId,
    required this.reason,
    this.additionalInfo,
    required this.status,
    this.adminAction,
    this.adminNotes,
    required this.reportedAt,
    this.reviewedAt,
    this.reviewedBy,
  });

  PostReportModel copyWith({
    String? id,
    String? userId,
    String? reporterName,
    String? reporterImage,
    String? postId,
    String? postContent,
    String? postAuthorName,
    String? postAuthorId,
    String? reason,
    String? additionalInfo,
    String? status,
    String? adminAction,
    String? adminNotes,
    DateTime? reportedAt,
    DateTime? reviewedAt,
    String? reviewedBy,
  }) {
    return PostReportModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      reporterName: reporterName ?? this.reporterName,
      reporterImage: reporterImage ?? this.reporterImage,
      postId: postId ?? this.postId,
      postContent: postContent ?? this.postContent,
      postAuthorName: postAuthorName ?? this.postAuthorName,
      postAuthorId: postAuthorId ?? this.postAuthorId,
      reason: reason ?? this.reason,
      additionalInfo: additionalInfo ?? this.additionalInfo,
      status: status ?? this.status,
      adminAction: adminAction ?? this.adminAction,
      adminNotes: adminNotes ?? this.adminNotes,
      reportedAt: reportedAt ?? this.reportedAt,
      reviewedAt: reviewedAt ?? this.reviewedAt,
      reviewedBy: reviewedBy ?? this.reviewedBy,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'userId': userId,
      'reporterName': reporterName,
      'reporterImage': reporterImage,
      'postId': postId,
      'postContent': postContent,
      'postAuthorName': postAuthorName,
      'postAuthorId': postAuthorId,
      'reason': reason,
      'additionalInfo': additionalInfo,
      'status': status,
      'adminAction': adminAction,
      'adminNotes': adminNotes,
      'reportedAt': Timestamp.fromDate(reportedAt),
      'reviewedAt': reviewedAt != null ? Timestamp.fromDate(reviewedAt!) : null,
      'reviewedBy': reviewedBy,
    };
  }

  factory PostReportModel.fromMap(Map<String, dynamic> map) {
    try {
      print('Parsing PostReportModel from map: $map');

      // Handle null or missing values with defaults
      final String id = map['id'] as String? ?? '';
      final String userId = map['userId'] as String? ?? '';
      final String reporterName = map['reporterName'] as String? ?? '';
      final String reporterImage = map['reporterImage'] as String? ?? '';
      final String postId = map['postId'] as String? ?? '';
      final String postContent = map['postContent'] as String? ?? '';
      final String postAuthorName = map['postAuthorName'] as String? ?? '';
      final String postAuthorId = map['postAuthorId'] as String? ?? '';
      final String reason = map['reason'] as String? ?? '';
      final String? additionalInfo = map['additionalInfo'] as String?;
      final String status = map['status'] as String? ?? 'pending';
      final String? adminAction = map['adminAction'] as String?;
      final String? adminNotes = map['adminNotes'] as String?;

      // Handle timestamp conversion
      DateTime reportedAt;
      if (map['reportedAt'] is Timestamp) {
        reportedAt = (map['reportedAt'] as Timestamp).toDate();
      } else if (map['reportedAt'] is DateTime) {
        reportedAt = map['reportedAt'] as DateTime;
      } else if (map['timestamp'] is Timestamp) {
        reportedAt = (map['timestamp'] as Timestamp).toDate();
      } else if (map['timestamp'] is DateTime) {
        reportedAt = map['timestamp'] as DateTime;
      } else {
        reportedAt = DateTime.now();
        print(
          'Warning: reportedAt/timestamp is not a Timestamp, using current time',
        );
      }

      DateTime? reviewedAt;
      if (map['reviewedAt'] != null) {
        if (map['reviewedAt'] is Timestamp) {
          reviewedAt = (map['reviewedAt'] as Timestamp).toDate();
        } else if (map['reviewedAt'] is DateTime) {
          reviewedAt = map['reviewedAt'] as DateTime;
        }
      }

      final String? reviewedBy = map['reviewedBy'] as String?;

      return PostReportModel(
        id: id,
        userId: userId,
        reporterName: reporterName,
        reporterImage: reporterImage,
        postId: postId,
        postContent: postContent,
        postAuthorName: postAuthorName,
        postAuthorId: postAuthorId,
        reason: reason,
        additionalInfo: additionalInfo,
        status: status,
        adminAction: adminAction,
        adminNotes: adminNotes,
        reportedAt: reportedAt,
        reviewedAt: reviewedAt,
        reviewedBy: reviewedBy,
      );
    } catch (e, stackTrace) {
      print('Error parsing PostReportModel: $e');
      print('Stack trace: $stackTrace');
      print('Map data: $map');
      rethrow;
    }
  }

  String toJson() => json.encode(toMap());

  factory PostReportModel.fromJson(String source) =>
      PostReportModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'PostReportModel(id: $id, userId: $userId, reporterName: $reporterName, reporterImage: $reporterImage, postId: $postId, postContent: $postContent, postAuthorName: $postAuthorName, postAuthorId: $postAuthorId, reason: $reason, additionalInfo: $additionalInfo, status: $status, adminAction: $adminAction, adminNotes: $adminNotes, reportedAt: $reportedAt, reviewedAt: $reviewedAt, reviewedBy: $reviewedBy)';
  }

  @override
  bool operator ==(covariant PostReportModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.userId == userId &&
        other.reporterName == reporterName &&
        other.reporterImage == reporterImage &&
        other.postId == postId &&
        other.postContent == postContent &&
        other.postAuthorName == postAuthorName &&
        other.postAuthorId == postAuthorId &&
        other.reason == reason &&
        other.additionalInfo == additionalInfo &&
        other.status == status &&
        other.adminAction == adminAction &&
        other.adminNotes == adminNotes &&
        other.reportedAt == reportedAt &&
        other.reviewedAt == reviewedAt &&
        other.reviewedBy == reviewedBy;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        userId.hashCode ^
        reporterName.hashCode ^
        reporterImage.hashCode ^
        postId.hashCode ^
        postContent.hashCode ^
        postAuthorName.hashCode ^
        postAuthorId.hashCode ^
        reason.hashCode ^
        additionalInfo.hashCode ^
        status.hashCode ^
        adminAction.hashCode ^
        adminNotes.hashCode ^
        reportedAt.hashCode ^
        reviewedAt.hashCode ^
        reviewedBy.hashCode;
  }
}
