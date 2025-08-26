// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class JoinRequestModel {
  final String docID;
  final String userUID;
  final String userName;
  final String userImageURL;
  final String userEmail;
  final String nookName;
  final String nookID;
  final String nookLogoImageURL;
  final String status;
  JoinRequestModel({
    required this.docID,
    required this.userUID,
    required this.userName,
    required this.userImageURL,
    required this.userEmail,
    required this.nookName,
    required this.nookID,
    required this.nookLogoImageURL,
    required this.status,
  });

  JoinRequestModel copyWith({
    String? docID,
    String? userUID,
    String? userName,
    String? userImageURL,
    String? userEmail,
    String? nookName,
    String? nookID,
    String? nookLogoImageURL,
    String? status,
  }) {
    return JoinRequestModel(
      docID: docID ?? this.docID,
      userUID: userUID ?? this.userUID,
      userName: userName ?? this.userName,
      userImageURL: userImageURL ?? this.userImageURL,
      userEmail: userEmail ?? this.userEmail,
      nookName: nookName ?? this.nookName,
      nookID: nookID ?? this.nookID,
      nookLogoImageURL: nookLogoImageURL ?? this.nookLogoImageURL,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'docID': docID,
      'userUID': userUID,
      'userName': userName,
      'userImageURL': userImageURL,
      'userEmail': userEmail,
      'nookName': nookName,
      'nookID': nookID,
      'nookLogoImageURL': nookLogoImageURL,
      'status': status,
    };
  }

  factory JoinRequestModel.fromMap(Map<String, dynamic> map) {
    return JoinRequestModel(
      docID: map['docID'] as String,
      userUID: map['userUID'] as String,
      userName: map['userName'] as String,
      userImageURL: map['userImageURL'] as String,
      userEmail: map['userEmail'] as String,
      nookName: map['nookName'] as String,
      nookID: map['nookID'] as String,
      nookLogoImageURL: map['nookLogoImageURL'] as String,
      status: map['status'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory JoinRequestModel.fromJson(String source) =>
      JoinRequestModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'JoinRequestModel(docID: $docID, userUID: $userUID, userName: $userName, userImageURL: $userImageURL, userEmail: $userEmail, nookName: $nookName, nookID: $nookID, nookLogoImageURL: $nookLogoImageURL, status: $status)';
  }

  @override
  bool operator ==(covariant JoinRequestModel other) {
    if (identical(this, other)) return true;

    return other.docID == docID &&
        other.userUID == userUID &&
        other.userName == userName &&
        other.userImageURL == userImageURL &&
        other.userEmail == userEmail &&
        other.nookName == nookName &&
        other.nookID == nookID &&
        other.nookLogoImageURL == nookLogoImageURL &&
        other.status == status;
  }

  @override
  int get hashCode {
    return docID.hashCode ^
        userUID.hashCode ^
        userName.hashCode ^
        userImageURL.hashCode ^
        userEmail.hashCode ^
        nookName.hashCode ^
        nookID.hashCode ^
        nookLogoImageURL.hashCode ^
        status.hashCode;
  }
}
