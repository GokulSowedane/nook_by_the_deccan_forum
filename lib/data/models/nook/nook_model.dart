// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

class NookModel {
  final String docID;
  final String nookProfileImage;
  final String nookName;
  final String nookImage;
  final String nookDescription;
  final String? location;
  final String? createdBy;
  final DateTime timeOfCreation;
  final List<String> manager;
  final List<String> users;
  final List<String> industryProfessionals;
  final String paymentAccountID;
  final List<String?> emailInvitations;
  final List<String?> joinRequests;
  final List<String> bannedUserList;
  final List<String> warnedUserList;

  NookModel({
    required this.docID,
    required this.nookProfileImage,
    required this.nookName,
    required this.nookImage,
    required this.nookDescription,
    this.location,
    this.createdBy,
    required this.timeOfCreation,
    required this.manager,
    required this.users,
    required this.industryProfessionals,
    required this.paymentAccountID,
    required this.emailInvitations,
    required this.joinRequests,
    required this.bannedUserList,
    required this.warnedUserList,
  });

  NookModel copyWith({
    String? docID,
    String? nookProfileImage,
    String? nookName,
    String? nookImage,
    String? nookDescription,
    String? location,
    String? createdBy,
    DateTime? timeOfCreation,
    List<String>? manager,
    List<String>? users,
    List<String>? industryProfessionals,
    String? paymentAccountID,
    List<String?>? emailInvitations,
    List<String?>? joinRequests,
    List<String>? bannedUserList,
    List<String>? warnedUserList,
  }) {
    return NookModel(
      docID: docID ?? this.docID,
      nookProfileImage: nookProfileImage ?? this.nookProfileImage,
      nookName: nookName ?? this.nookName,
      nookImage: nookImage ?? this.nookImage,
      nookDescription: nookDescription ?? this.nookDescription,
      location: location ?? this.location,
      createdBy: createdBy ?? this.createdBy,
      timeOfCreation: timeOfCreation ?? this.timeOfCreation,
      manager: manager ?? this.manager,
      users: users ?? this.users,
      industryProfessionals:
          industryProfessionals ?? this.industryProfessionals,
      paymentAccountID: paymentAccountID ?? this.paymentAccountID,
      emailInvitations: emailInvitations ?? this.emailInvitations,
      joinRequests: joinRequests ?? this.joinRequests,
      bannedUserList: bannedUserList ?? this.bannedUserList,
      warnedUserList: warnedUserList ?? this.warnedUserList,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'docID': docID,
      'nookProfileImage': nookProfileImage,
      'nookName': nookName,
      'nookImage': nookImage,
      'nookDescription': nookDescription,
      'location': location,
      'createdBy': createdBy,
      'timeOfCreation': timeOfCreation.millisecondsSinceEpoch,
      'manager': manager,
      'users': users,
      'industryProfessionals': industryProfessionals,
      'paymentAccountID': paymentAccountID,
      'emailInvitations': emailInvitations,
      'joinRequests': joinRequests,
      'bannedUserList': bannedUserList,
      'warnedUserList': warnedUserList,
    };
  }

  factory NookModel.fromMap(Map<String, dynamic> map) {
    return NookModel(
      docID: map['docID'] ?? '',
      nookProfileImage: map['nookProfileImage'] ?? '',
      nookName: map['nookName'] ?? '',
      nookImage: map['nookImage'] ?? '',
      nookDescription: map['nookDescription'] ?? '',
      location: map['location'],
      createdBy: map['createdBy'],
      timeOfCreation: DateTime.fromMillisecondsSinceEpoch(
        map['timeOfCreation'] ?? DateTime.now().millisecondsSinceEpoch,
      ),
      manager: List<String>.from(map['manager'] ?? []),
      users: List<String>.from(map['users'] ?? []),
      industryProfessionals: List<String>.from(
        map['industryProfessionals'] ?? [],
      ),
      paymentAccountID: map['paymentAccountID'] ?? '',
      emailInvitations: List<String?>.from(map['emailInvitations'] ?? []),
      joinRequests: List<String?>.from(map['joinRequests'] ?? []),
      bannedUserList: List<String>.from(map['bannedUserList'] ?? []),
      warnedUserList: List<String>.from(map['warnedUserList'] ?? []),
    );
  }

  String toJson() => json.encode(toMap());

  factory NookModel.fromJson(String source) =>
      NookModel.fromMap(json.decode(source));

  @override
  String toString() {
    return 'NookModel(docID: $docID, nookProfileImage: $nookProfileImage, nookName: $nookName, nookImage: $nookImage, nookDescription: $nookDescription, location: $location, createdBy: $createdBy, timeOfCreation: $timeOfCreation, manager: $manager, users: $users, industryProfessionals: $industryProfessionals, paymentAccountID: $paymentAccountID, emailInvitations: $emailInvitations, joinRequests: $joinRequests, bannedUserList: $bannedUserList, warnedUserList: $warnedUserList)';
  }

  @override
  bool operator ==(covariant NookModel other) {
    if (identical(this, other)) return true;

    return other.docID == docID &&
        other.nookProfileImage == nookProfileImage &&
        other.nookName == nookName &&
        other.nookImage == nookImage &&
        other.nookDescription == nookDescription &&
        other.location == location &&
        other.createdBy == createdBy &&
        other.timeOfCreation == timeOfCreation &&
        listEquals(other.manager, manager) &&
        listEquals(other.users, users) &&
        listEquals(other.industryProfessionals, industryProfessionals) &&
        other.paymentAccountID == paymentAccountID &&
        listEquals(other.emailInvitations, emailInvitations) &&
        listEquals(other.joinRequests, joinRequests) &&
        listEquals(other.bannedUserList, bannedUserList) &&
        listEquals(other.warnedUserList, warnedUserList);
  }

  @override
  int get hashCode {
    return docID.hashCode ^
        nookProfileImage.hashCode ^
        nookName.hashCode ^
        nookImage.hashCode ^
        nookDescription.hashCode ^
        location.hashCode ^
        createdBy.hashCode ^
        timeOfCreation.hashCode ^
        manager.hashCode ^
        users.hashCode ^
        industryProfessionals.hashCode ^
        paymentAccountID.hashCode ^
        emailInvitations.hashCode ^
        joinRequests.hashCode ^
        bannedUserList.hashCode ^
        warnedUserList.hashCode;
  }
}
