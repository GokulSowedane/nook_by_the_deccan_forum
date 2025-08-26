// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

class UserProfileModel {
  final DateTime? profileCreatedTime;
  final String? userImageURL;
  final String? userUID;
  final String? firstName;
  final String? lastName;
  final String? emailId;
  final String? profession;
  final String? phoneNumber;
  final String? ageGroup;
  final String? gender;
  final String? privacy;
  final String? industryExperience;
  final String? currentPostcode;
  final String? groupId;
  final bool? isAdmin;
  final bool? isUser;
  final bool? isManager;
  final bool? isIndustryProfessional;
  final bool? isFormFillComplete;
  final String? recordingReference;
  final String? fcmToken;
  final bool? offerSupport;
  final bool? isProfileCompleted;
  final List<String>? questionModel;
  final List<String>? reasonToJoin;
  final List<String>? interestedEvenType;
  final int? profileCompletedPercentage;
  final String? chatEncryptionPublicKey;
  final String? chatEncryptionPrivateKey;
  final bool? isUserBlocked;
  UserProfileModel({
    this.profileCreatedTime,
    this.userImageURL,
    this.userUID,
    this.firstName,
    this.lastName,
    this.emailId,
    this.profession,
    this.phoneNumber,
    this.ageGroup,
    this.gender,
    this.privacy,
    this.industryExperience,
    this.currentPostcode,
    this.groupId,
    this.isAdmin,
    this.isUser,
    this.isManager,
    this.isIndustryProfessional,
    this.isFormFillComplete,
    this.recordingReference,
    this.fcmToken,
    this.offerSupport,
    this.isProfileCompleted,
    this.questionModel,
    this.reasonToJoin,
    this.interestedEvenType,
    this.profileCompletedPercentage,
    this.chatEncryptionPublicKey,
    this.chatEncryptionPrivateKey,
    this.isUserBlocked,
  });

  UserProfileModel copyWith({
    String? docID,
    DateTime? profileCreatedTime,
    String? userImageURL,
    String? userUID,
    String? firstName,
    String? lastName,
    String? emailId,
    String? profession,
    String? phoneNumber,
    String? ageGroup,
    String? gender,
    String? privacy,
    String? industryExperience,
    String? currentPostcode,
    String? groupId,
    bool? isAdmin,
    bool? isUser,
    bool? isManager,
    bool? isIndustryProfessional,
    bool? isFormFillComplete,
    String? recordingReference,
    String? fcmToken,
    bool? offerSupport,
    bool? isProfileCompleted,
    List<String>? questionModel,
    List<String>? reasonToJoin,
    List<String>? interestedEvenType,
    int? profileCompletedPercentage,
    String? chatEncryptionPublicKey,
    String? chatEncryptionPrivateKey,
    bool? isUserBlocked,
  }) {
    return UserProfileModel(
      profileCreatedTime: profileCreatedTime ?? this.profileCreatedTime,
      userImageURL: userImageURL ?? this.userImageURL,
      userUID: userUID ?? this.userUID,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      emailId: emailId ?? this.emailId,
      profession: profession ?? this.profession,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      ageGroup: ageGroup ?? this.ageGroup,
      gender: gender ?? this.gender,
      privacy: privacy ?? this.privacy,
      industryExperience: industryExperience ?? this.industryExperience,
      currentPostcode: currentPostcode ?? this.currentPostcode,
      groupId: groupId ?? this.groupId,
      isAdmin: isAdmin ?? this.isAdmin,
      isUser: isUser ?? this.isUser,
      isManager: isManager ?? this.isManager,
      isIndustryProfessional:
          isIndustryProfessional ?? this.isIndustryProfessional,
      isFormFillComplete: isFormFillComplete ?? this.isFormFillComplete,
      recordingReference: recordingReference ?? this.recordingReference,
      fcmToken: fcmToken ?? this.fcmToken,
      offerSupport: offerSupport ?? this.offerSupport,
      isProfileCompleted: isProfileCompleted ?? this.isProfileCompleted,
      questionModel: questionModel ?? this.questionModel,
      reasonToJoin: reasonToJoin ?? this.reasonToJoin,
      interestedEvenType: interestedEvenType ?? this.interestedEvenType,
      profileCompletedPercentage:
          profileCompletedPercentage ?? this.profileCompletedPercentage,
      chatEncryptionPublicKey:
          chatEncryptionPublicKey ?? this.chatEncryptionPublicKey,
      chatEncryptionPrivateKey:
          chatEncryptionPrivateKey ?? this.chatEncryptionPrivateKey,
      isUserBlocked: isUserBlocked ?? this.isUserBlocked,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'profileCreatedTime': profileCreatedTime?.millisecondsSinceEpoch,
      'userImageURL': userImageURL,
      'userUID': userUID,
      'firstName': firstName,
      'lastName': lastName,
      'emailId': emailId,
      'profession': profession,
      'phoneNumber': phoneNumber,
      'ageGroup': ageGroup,
      'gender': gender,
      'privacy': privacy,
      'industryExperience': industryExperience,
      'currentPostcode': currentPostcode,
      'groupId': groupId,
      'isAdmin': isAdmin,
      'isUser': isUser,
      'isManager': isManager,
      'isIndustryProfessional': isIndustryProfessional,
      'isFormFillComplete': isFormFillComplete,
      'recordingReference': recordingReference,
      'fcmToken': fcmToken,
      'offerSupport': offerSupport,
      'isProfileCompleted': isProfileCompleted,
      'questionModel': questionModel,
      'reasonToJoin': reasonToJoin,
      'interestedEvenType': interestedEvenType,
      'profileCompletedPercentage': profileCompletedPercentage,
      'chatEncryptionPublicKey': chatEncryptionPublicKey,
      'chatEncryptionPrivateKey': chatEncryptionPrivateKey,
      'isUserBlocked': isUserBlocked,
    };
  }

  factory UserProfileModel.fromMap(Map<String, dynamic> map) {
    return UserProfileModel(
      profileCreatedTime:
          map['profileCreatedTime'] != null
              ? DateTime.fromMillisecondsSinceEpoch(
                map['profileCreatedTime'] as int,
              )
              : null,
      userImageURL:
          map['userImageURL'] != null ? map['userImageURL'] as String : null,
      userUID: map['userUID'] != null ? map['userUID'] as String : null,
      firstName: map['firstName'] != null ? map['firstName'] as String : null,
      lastName: map['lastName'] != null ? map['lastName'] as String : null,
      emailId: map['emailId'] != null ? map['emailId'] as String : null,
      profession:
          map['profession'] != null ? map['profession'] as String : null,
      phoneNumber:
          map['phoneNumber'] != null ? map['phoneNumber'] as String : null,
      ageGroup: map['ageGroup'] != null ? map['ageGroup'] as String : null,
      gender: map['gender'] != null ? map['gender'] as String : null,
      privacy: map['privacy'] != null ? map['privacy'] as String : null,
      industryExperience:
          map['industryExperience'] != null
              ? map['industryExperience'] as String
              : null,
      currentPostcode:
          map['currentPostcode'] != null
              ? map['currentPostcode'] as String
              : null,
      groupId: map['groupId'] != null ? map['groupId'] as String : null,
      isAdmin: map['isAdmin'] != null ? map['isAdmin'] as bool : null,
      isUser: map['isUser'] != null ? map['isUser'] as bool : null,
      isManager: map['isManager'] != null ? map['isManager'] as bool : null,
      isIndustryProfessional:
          map['isIndustryProfessional'] != null
              ? map['isIndustryProfessional'] as bool
              : null,
      isFormFillComplete:
          map['isFormFillComplete'] != null
              ? map['isFormFillComplete'] as bool
              : null,
      recordingReference:
          map['recordingReference'] != null
              ? map['recordingReference'] as String
              : null,
      fcmToken: map['fcmToken'] != null ? map['fcmToken'] as String : null,
      offerSupport:
          map['offerSupport'] != null ? map['offerSupport'] as bool : null,
      isProfileCompleted:
          map['isProfileCompleted'] != null
              ? map['isProfileCompleted'] as bool
              : null,
      questionModel:
          map['questionModel'] != null
              ? List<String>.from((map['questionModel'] as List<String>))
              : null,
      reasonToJoin:
          map['reasonToJoin'] != null
              ? List<String>.from((map['reasonToJoin'] as List<String>))
              : null,
      interestedEvenType:
          map['interestedEvenType'] != null
              ? List<String>.from((map['interestedEvenType'] as List<String>))
              : null,
      profileCompletedPercentage:
          map['profileCompletedPercentage'] != null
              ? map['profileCompletedPercentage'] as int
              : null,
      chatEncryptionPublicKey:
          map['chatEncryptionPublicKey'] != null
              ? map['chatEncryptionPublicKey'] as String
              : null,
      chatEncryptionPrivateKey:
          map['chatEncryptionPrivateKey'] != null
              ? map['chatEncryptionPrivateKey'] as String
              : null,
      isUserBlocked:
          map['isUserBlocked'] != null ? map['isUserBlocked'] as bool : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserProfileModel.fromJson(String source) =>
      UserProfileModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'UserProfileModel( profileCreatedTime: $profileCreatedTime, userImageURL: $userImageURL, userUID: $userUID, firstName: $firstName, lastName: $lastName, emailId: $emailId, profession: $profession, phoneNumber: $phoneNumber, ageGroup: $ageGroup, gender: $gender, privacy: $privacy, industryExperience: $industryExperience, currentPostcode: $currentPostcode, groupId: $groupId, isAdmin: $isAdmin, isUser: $isUser, isManager: $isManager, isIndustryProfessional: $isIndustryProfessional, isFormFillComplete: $isFormFillComplete, recordingReference: $recordingReference, fcmToken: $fcmToken, offerSupport: $offerSupport, isProfileCompleted: $isProfileCompleted, questionModel: $questionModel, reasonToJoin: $reasonToJoin, interestedEvenType: $interestedEvenType, profileCompletedPercentage: $profileCompletedPercentage, chatEncryptionPublicKey: $chatEncryptionPublicKey, chatEncryptionPrivateKey: $chatEncryptionPrivateKey, isUserBlocked: $isUserBlocked)';
  }

  @override
  bool operator ==(covariant UserProfileModel other) {
    if (identical(this, other)) return true;

    return other.profileCreatedTime == profileCreatedTime &&
        other.userImageURL == userImageURL &&
        other.userUID == userUID &&
        other.firstName == firstName &&
        other.lastName == lastName &&
        other.emailId == emailId &&
        other.profession == profession &&
        other.phoneNumber == phoneNumber &&
        other.ageGroup == ageGroup &&
        other.gender == gender &&
        other.privacy == privacy &&
        other.industryExperience == industryExperience &&
        other.currentPostcode == currentPostcode &&
        other.groupId == groupId &&
        other.isAdmin == isAdmin &&
        other.isUser == isUser &&
        other.isManager == isManager &&
        other.isIndustryProfessional == isIndustryProfessional &&
        other.isFormFillComplete == isFormFillComplete &&
        other.recordingReference == recordingReference &&
        other.fcmToken == fcmToken &&
        other.offerSupport == offerSupport &&
        other.isProfileCompleted == isProfileCompleted &&
        listEquals(other.questionModel, questionModel) &&
        listEquals(other.reasonToJoin, reasonToJoin) &&
        listEquals(other.interestedEvenType, interestedEvenType) &&
        other.profileCompletedPercentage == profileCompletedPercentage &&
        other.chatEncryptionPublicKey == chatEncryptionPublicKey &&
        other.chatEncryptionPrivateKey == chatEncryptionPrivateKey &&
        other.isUserBlocked == isUserBlocked;
  }

  @override
  int get hashCode {
    return profileCreatedTime.hashCode ^
        userImageURL.hashCode ^
        userUID.hashCode ^
        firstName.hashCode ^
        lastName.hashCode ^
        emailId.hashCode ^
        phoneNumber.hashCode ^
        ageGroup.hashCode ^
        gender.hashCode ^
        privacy.hashCode ^
        industryExperience.hashCode ^
        currentPostcode.hashCode ^
        groupId.hashCode ^
        isAdmin.hashCode ^
        isUser.hashCode ^
        isManager.hashCode ^
        isIndustryProfessional.hashCode ^
        isFormFillComplete.hashCode ^
        recordingReference.hashCode ^
        fcmToken.hashCode ^
        offerSupport.hashCode ^
        isProfileCompleted.hashCode ^
        questionModel.hashCode ^
        reasonToJoin.hashCode ^
        interestedEvenType.hashCode ^
        profileCompletedPercentage.hashCode ^
        chatEncryptionPublicKey.hashCode ^
        chatEncryptionPrivateKey.hashCode ^
        isUserBlocked.hashCode;
  }
}
