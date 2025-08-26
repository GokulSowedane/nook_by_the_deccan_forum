// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class NookUserModel {
  String docID;
  String nookID;
  String nookName;
  String nookAdminUID;
  String userUID;
  String userEmail;
  String userName;
  String userimage;
  bool isNookAdmin;
  bool isNookManager;
  bool isProfessionalUser;
  bool isBlockedUser;
  bool isWarnedUser;
  bool isStaff;
  DateTime timeOfJoin;
  NookUserModel({
    required this.docID,
    required this.nookID,
    required this.nookName,
    required this.nookAdminUID,
    required this.userUID,
    required this.userEmail,
    required this.userName,
    required this.userimage,
    required this.isNookAdmin,
    required this.isNookManager,
    required this.isProfessionalUser,
    required this.isBlockedUser,
    required this.isWarnedUser,
    required this.isStaff,
    required this.timeOfJoin,
  });

  NookUserModel copyWith({
    String? docID,
    String? nookID,
    String? nookName,
    String? nookAdminUID,
    String? userUID,
    String? userEmail,
    String? userName,
    String? userimage,
    bool? isNookAdmin,
    bool? isNookManager,
    bool? isProfessionalUser,
    bool? isBlockedUser,
    bool? isWarnedUser,
    bool? isStaff,
    DateTime? timeOfJoin,
  }) {
    return NookUserModel(
      docID: docID ?? this.docID,
      nookID: nookID ?? this.nookID,
      nookName: nookName ?? this.nookName,
      nookAdminUID: nookAdminUID ?? this.nookAdminUID,
      userUID: userUID ?? this.userUID,
      userEmail: userEmail ?? this.userEmail,
      userName: userName ?? this.userName,
      userimage: userimage ?? this.userimage,
      isNookAdmin: isNookAdmin ?? this.isNookAdmin,
      isNookManager: isNookManager ?? this.isNookManager,
      isProfessionalUser: isProfessionalUser ?? this.isProfessionalUser,
      isBlockedUser: isBlockedUser ?? this.isBlockedUser,
      isWarnedUser: isWarnedUser ?? this.isWarnedUser,
      isStaff: isStaff ?? this.isStaff,
      timeOfJoin: timeOfJoin ?? this.timeOfJoin,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'docID': docID,
      'nookID': nookID,
      'nookName': nookName,
      'nookAdminUID': nookAdminUID,
      'userUID': userUID,
      'userEmail': userEmail,
      'userName': userName,
      'userimage': userimage,
      'isNookAdmin': isNookAdmin,
      'isNookManager': isNookManager,
      'isProfessionalUser': isProfessionalUser,
      'isBlockedUser': isBlockedUser,
      'isWarnedUser': isWarnedUser,
      'isStaff': isStaff,
      'timeOfJoin': timeOfJoin.millisecondsSinceEpoch,
    };
  }

  factory NookUserModel.fromMap(Map<String, dynamic> map) {
    return NookUserModel(
      docID: map['docID'] as String,
      nookID: map['nookID'] as String,
      nookName: map['nookName'] as String,
      nookAdminUID: map['nookAdminUID'] as String,
      userUID: map['userUID'] as String,
      userEmail: map['userEmail'] as String,
      userName: map['userName'] as String? ?? '',
      userimage: map['userimage'] as String,
      isNookAdmin: map['isNookAdmin'] as bool,
      isNookManager: map['isNookManager'] as bool,
      isProfessionalUser: map['isProfessionalUser'] as bool,
      isBlockedUser: map['isBlockedUser'] as bool,
      isWarnedUser: map['isWarnedUser'] as bool,
      isStaff: map['isStaff'] as bool,
      timeOfJoin: DateTime.fromMillisecondsSinceEpoch(map['timeOfJoin'] as int),
    );
  }

  String toJson() => json.encode(toMap());

  factory NookUserModel.fromJson(String source) =>
      NookUserModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'NookUserModel(docID: $docID, nookID: $nookID, nookName: $nookName, nookAdminUID: $nookAdminUID, userUID: $userUID, userEmail: $userEmail, userName: $userName, userimage: $userimage, isNookAdmin: $isNookAdmin, isNookManager: $isNookManager, isProfessionalUser: $isProfessionalUser, isBlockedUser: $isBlockedUser, isWarnedUser: $isWarnedUser, isStaff: $isStaff, timeOfJoin: $timeOfJoin)';
  }

  @override
  bool operator ==(covariant NookUserModel other) {
    if (identical(this, other)) return true;

    return other.docID == docID &&
        other.nookID == nookID &&
        other.nookName == nookName &&
        other.nookAdminUID == nookAdminUID &&
        other.userUID == userUID &&
        other.userEmail == userEmail &&
        other.userName == userName &&
        other.userimage == userimage &&
        other.isNookAdmin == isNookAdmin &&
        other.isNookManager == isNookManager &&
        other.isProfessionalUser == isProfessionalUser &&
        other.isBlockedUser == isBlockedUser &&
        other.isWarnedUser == isWarnedUser &&
        other.isStaff == isStaff &&
        other.timeOfJoin == timeOfJoin;
  }

  @override
  int get hashCode {
    return docID.hashCode ^
        nookID.hashCode ^
        nookName.hashCode ^
        nookAdminUID.hashCode ^
        userUID.hashCode ^
        userEmail.hashCode ^
        userName.hashCode ^
        userimage.hashCode ^
        isNookAdmin.hashCode ^
        isNookManager.hashCode ^
        isProfessionalUser.hashCode ^
        isBlockedUser.hashCode ^
        isWarnedUser.hashCode ^
        isStaff.hashCode ^
        timeOfJoin.hashCode;
  }
}
