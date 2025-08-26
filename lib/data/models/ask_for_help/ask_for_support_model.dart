class AskForSupportModel {
  final String id;
  final String userId;
  final String userimageURL;
  final String userName;
  final String userEmail;
  final String userMobile;
  final String userFcmToken;
  final String postContent;
  final String typeOfSuppport;
  final String typeOfProfessionalNeeded;
  final String adminApprovalStatus;
  final String adminRejectionMessage;

  final String chatStatus;
  final String? assinedProfessionalId;
  final String? assinedProfessionalStatus;
  final String? assinedProfessionalImageURL;
  final String? assinedProfessionalemail;
  final String? assinedProfessionalphone;
  final String? assinedProfessionalName;
  final String? assinedProfessionalFcmToken;
  final String? professionalRatingDocID;
  final DateTime createdAt;
  final DateTime? professionalRatingDateTime;
  final double? professionalRating;
  final String? professionalReview;
  final String? professionalReviewComment;
  final String? professionalRejectionMessage;
  final int? closedAt;
  final String? closedBy;
  final String? closedByType;
  final int? lastActivity;
  final int? lastUpdated;

  AskForSupportModel({
    required this.id,
    required this.userId,
    required this.userimageURL,
    required this.userName,
    required this.userEmail,
    required this.userMobile,
    required this.userFcmToken,
    required this.postContent,
    required this.typeOfSuppport,
    required this.typeOfProfessionalNeeded,
    required this.adminApprovalStatus,
    required this.adminRejectionMessage,

    required this.chatStatus,
    required this.createdAt,
    this.assinedProfessionalId,
    this.assinedProfessionalStatus,
    this.assinedProfessionalImageURL,
    this.assinedProfessionalemail,
    this.assinedProfessionalphone,
    this.assinedProfessionalName,
    this.assinedProfessionalFcmToken,
    this.professionalRatingDocID,
    this.professionalRatingDateTime,
    this.professionalRating,
    this.professionalReview,
    this.professionalReviewComment,
    this.professionalRejectionMessage,
    this.closedAt,
    this.closedBy,
    this.closedByType,
    this.lastActivity,
    this.lastUpdated,
  });

  factory AskForSupportModel.fromMap(Map<String, dynamic> map) {
    return AskForSupportModel(
      id: map['id'] ?? '',
      userId: map['userId'] ?? '',
      userimageURL: map['userimageURL'] ?? '',
      userName: map['userName'] ?? '',
      userEmail: map['userEmail'] ?? '',
      userMobile: map['userMobile'] ?? '',
      userFcmToken: map['userFcmToken'] ?? '',
      postContent: map['postContent'] ?? '',
      typeOfSuppport: map['typeOfSuppport'] ?? '',
      typeOfProfessionalNeeded: map['typeOfProfessionalNeeded'] ?? '',
      adminApprovalStatus: map['adminApprovalStatus'] ?? '',
      adminRejectionMessage: map['adminRejectionMessage'] ?? '',
      assinedProfessionalId: map['assinedProfessionalId'] ?? '',
      assinedProfessionalStatus: map['assinedProfessionalStatus'] ?? '',
      assinedProfessionalImageURL: map['assinedProfessionalImageURL'] ?? '',
      assinedProfessionalemail: map['assinedProfessionalemail'] ?? '',
      assinedProfessionalphone: map['assinedProfessionalphone'] ?? '',
      assinedProfessionalName: map['assinedProfessionalName'] ?? '',
      assinedProfessionalFcmToken: map['assinedProfessionalFcmToken'] ?? '',
      chatStatus: map['chatStatus'] ?? '',
      professionalRatingDocID: map['professionalRatingDocID'] ?? '',
      createdAt:
          map['createdAt'] is DateTime
              ? map['createdAt']
              : (map['createdAt'] != null
                  ? DateTime.tryParse(map['createdAt'].toString()) ??
                      DateTime.now()
                  : DateTime.now()),
      professionalRatingDateTime:
          map['professionalRatingDateTime'] is DateTime
              ? map['professionalRatingDateTime']
              : (map['professionalRatingDateTime'] != null
                  ? DateTime.tryParse(
                        map['professionalRatingDateTime'].toString(),
                      ) ??
                      DateTime.now()
                  : DateTime.now()),
      professionalRating:
          map['professionalRating'] is double
              ? map['professionalRating']
              : (map['professionalRating'] != null
                  ? double.tryParse(map['professionalRating'].toString()) ?? 0.0
                  : 0.0),
      professionalReview: map['professionalReview'] ?? '',
      professionalReviewComment: map['professionalReviewComment'] ?? '',
      professionalRejectionMessage: map['professionalRejectionMessage'] ?? '',
      closedAt:
          map['closedAt'] is int
              ? map['closedAt']
              : (map['closedAt'] != null
                  ? int.tryParse(map['closedAt'].toString())
                  : null),
      closedBy: map['closedBy'] ?? '',
      closedByType: map['closedByType'] ?? '',
      lastActivity:
          map['lastActivity'] is int
              ? map['lastActivity']
              : (map['lastActivity'] != null
                  ? int.tryParse(map['lastActivity'].toString())
                  : null),
      lastUpdated:
          map['lastUpdated'] is int
              ? map['lastUpdated']
              : (map['lastUpdated'] != null
                  ? int.tryParse(map['lastUpdated'].toString())
                  : null),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'userimageURL': userimageURL,
      'userName': userName,
      'userEmail': userEmail,
      'userMobile': userMobile,
      'userFcmToken': userFcmToken,
      'postContent': postContent,
      'typeOfSuppport': typeOfSuppport,
      'typeOfProfessionalNeeded': typeOfProfessionalNeeded,
      'adminApprovalStatus': adminApprovalStatus,
      'adminRejectionMessage': adminRejectionMessage,
      'assinedProfessionalId': assinedProfessionalId,
      'assinedProfessionalStatus': assinedProfessionalStatus,
      'assinedProfessionalImageURL': assinedProfessionalImageURL,
      'assinedProfessionalemail': assinedProfessionalemail,
      'assinedProfessionalphone': assinedProfessionalphone,
      'assinedProfessionalName': assinedProfessionalName,
      'assinedProfessionalFcmToken': assinedProfessionalFcmToken,
      'chatStatus': chatStatus,
      'professionalRatingDocID': professionalRatingDocID,
      'createdAt': createdAt.toIso8601String(),
      'professionalRatingDateTime':
          professionalRatingDateTime?.toIso8601String(),
      'professionalRating': professionalRating,
      'professionalReview': professionalReview,
      'professionalReviewComment': professionalReviewComment,
      'professionalRejectionMessage': professionalRejectionMessage,
      'closedAt': closedAt,
      'closedBy': closedBy,
      'closedByType': closedByType,
      'lastActivity': lastActivity,
      'lastUpdated': lastUpdated,
    };
  }

  AskForSupportModel copyWith({
    String? id,
    String? userId,
    String? userimageURL,
    String? userName,
    String? userEmail,
    String? userMobile,
    String? userFcmToken,
    String? postContent,
    String? typeOfSuppport,
    String? typeOfProfessionalNeeded,
    String? adminApprovalStatus,
    String? adminRejectionMessage,
    String? chatStatus,
    String? assinedProfessionalId,
    String? assinedProfessionalStatus,
    String? assinedProfessionalImageURL,
    String? assinedProfessionalemail,
    String? assinedProfessionalphone,
    String? assinedProfessionalName,
    String? assinedProfessionalFcmToken,
    String? professionalRatingDocID,
    DateTime? createdAt,
    DateTime? professionalRatingDateTime,
    double? professionalRating,
    String? professionalReview,
    String? professionalReviewComment,
    String? professionalRejectionMessage,
    int? closedAt,
    String? closedBy,
    String? closedByType,
    int? lastActivity,
    int? lastUpdated,
  }) {
    return AskForSupportModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userimageURL: userimageURL ?? this.userimageURL,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      userMobile: userMobile ?? this.userMobile,
      userFcmToken: userFcmToken ?? this.userFcmToken,
      postContent: postContent ?? this.postContent,
      typeOfSuppport: typeOfSuppport ?? this.typeOfSuppport,
      typeOfProfessionalNeeded:
          typeOfProfessionalNeeded ?? this.typeOfProfessionalNeeded,
      adminApprovalStatus: adminApprovalStatus ?? this.adminApprovalStatus,
      adminRejectionMessage:
          adminRejectionMessage ?? this.adminRejectionMessage,
      chatStatus: chatStatus ?? this.chatStatus,
      assinedProfessionalId:
          assinedProfessionalId ?? this.assinedProfessionalId,
      assinedProfessionalStatus:
          assinedProfessionalStatus ?? this.assinedProfessionalStatus,
      assinedProfessionalImageURL:
          assinedProfessionalImageURL ?? this.assinedProfessionalImageURL,
      assinedProfessionalemail:
          assinedProfessionalemail ?? this.assinedProfessionalemail,
      assinedProfessionalphone:
          assinedProfessionalphone ?? this.assinedProfessionalphone,
      assinedProfessionalName:
          assinedProfessionalName ?? this.assinedProfessionalName,
      assinedProfessionalFcmToken:
          assinedProfessionalFcmToken ?? this.assinedProfessionalFcmToken,
      professionalRatingDocID:
          professionalRatingDocID ?? this.professionalRatingDocID,
      createdAt: createdAt ?? this.createdAt,
      professionalRatingDateTime:
          professionalRatingDateTime ?? this.professionalRatingDateTime,
      professionalRating: professionalRating ?? this.professionalRating,
      professionalReview: professionalReview ?? this.professionalReview,
      professionalReviewComment:
          professionalReviewComment ?? this.professionalReviewComment,
      professionalRejectionMessage:
          professionalRejectionMessage ?? this.professionalRejectionMessage,
      closedAt: closedAt ?? this.closedAt,
      closedBy: closedBy ?? this.closedBy,
      closedByType: closedByType ?? this.closedByType,
      lastActivity: lastActivity ?? this.lastActivity,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}
