import 'package:cloud_firestore/cloud_firestore.dart';

class MeetingsModel {
  final String meetingID;
  final String meetingName;
  final String meetingDescription;
  final DateTime meetingDate;
  final DateTime meetingTime;
  final String meetingLocation;
  final String meetingOrganizerID;
  final String meetingOrganizerName;
  final String meetingOrganizerEmail;
  final String meetingOrganizerPhone;
  final String meetingOrganizerImageUrl;
  final String meetingManagerID;
  final String meetingManagerName;
  final String meetingManagerEmail;
  final String meetingManagerPhone;
  final String nookName;
  final String nookID;
  final String meetingImageUrl;
  final bool isActive;
  final bool meetingWithTicket;
  final List<String> participantList;
  final String vipTicketPrice;
  final String regularTicketPrice;
  final String earlyBirdTicketPrice;
  final List<String> additionalImageUrl;
  final String totalSeatingCapacity;
  final String meetingCategory;
  final List<String> meetingTags;
  final double meetingLocationLatitude;
  final double meetingLocationLongitude;

  MeetingsModel({
    required this.meetingID,
    required this.meetingName,
    required this.meetingDescription,
    required this.meetingDate,
    required this.meetingTime,
    required this.meetingLocation,
    required this.meetingOrganizerID,
    required this.meetingOrganizerName,
    required this.meetingOrganizerEmail,
    required this.meetingOrganizerPhone,
    required this.meetingOrganizerImageUrl,
    required this.meetingManagerID,
    required this.meetingManagerName,
    required this.meetingManagerEmail,
    required this.meetingManagerPhone,
    required this.nookName,
    required this.nookID,
    required this.meetingImageUrl,
    required this.isActive,
    required this.meetingWithTicket,
    required this.participantList,
    required this.vipTicketPrice,
    required this.regularTicketPrice,
    required this.earlyBirdTicketPrice,
    required this.additionalImageUrl,
    required this.totalSeatingCapacity,
    required this.meetingCategory,
    required this.meetingTags,
    required this.meetingLocationLatitude,
    required this.meetingLocationLongitude,
  });

  factory MeetingsModel.fromMap(Map<String, dynamic> map) {
    return MeetingsModel(
      meetingID: map['meetingID'] ?? '',
      meetingName: map['meetingName'] ?? '',
      meetingDescription: map['meetingDescription'] ?? '',
      meetingDate: (map['meetingDate'] as Timestamp).toDate(),
      meetingTime: (map['meetingTime'] as Timestamp).toDate(),
      meetingLocation: map['meetingLocation'] ?? '',
      meetingOrganizerID: map['meetingOrganizerID'] ?? '',
      meetingOrganizerName: map['meetingOrganizerName'] ?? '',
      meetingOrganizerEmail: map['meetingOrganizerEmail'] ?? '',
      meetingOrganizerPhone: map['meetingOrganizerPhone'] ?? '',
      meetingOrganizerImageUrl: map['meetingOrganizerImageUrl'] ?? '',
      meetingManagerID: map['meetingManagerID'] ?? '',
      meetingManagerName: map['meetingManagerName'] ?? '',
      meetingManagerEmail: map['meetingManagerEmail'] ?? '',
      meetingManagerPhone: map['meetingManagerPhone'] ?? '',
      nookName: map['nookName'] ?? '',
      nookID: map['nookID'] ?? '',
      meetingImageUrl: map['meetingImageUrl'] ?? '',
      isActive: map['isActive'] ?? false,
      meetingWithTicket: map['meetingWithTicket'] ?? false,
      participantList: List<String>.from(map['participantList'] ?? []),
      vipTicketPrice: map['vipTicketPrice'] ?? '',
      regularTicketPrice: map['regularTicketPrice'] ?? '',
      earlyBirdTicketPrice: map['earlyBirdTicketPrice'] ?? '',
      additionalImageUrl: List<String>.from(map['additionalImageUrl'] ?? []),
      totalSeatingCapacity: map['totalSeatingCapacity'] ?? '',
      meetingCategory: map['meetingCategory'] ?? '',
      meetingTags: List<String>.from(map['meetingTags'] ?? []),
      meetingLocationLatitude:
          (map['meetingLocationLatitude'] as num?)?.toDouble() ?? 0.0,
      meetingLocationLongitude:
          (map['meetingLocationLongitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'meetingID': meetingID,
      'meetingName': meetingName,
      'meetingDescription': meetingDescription,
      'meetingDate': Timestamp.fromDate(meetingDate),
      'meetingTime': Timestamp.fromDate(meetingTime),
      'meetingLocation': meetingLocation,
      'meetingOrganizerID': meetingOrganizerID,
      'meetingOrganizerName': meetingOrganizerName,
      'meetingOrganizerEmail': meetingOrganizerEmail,
      'meetingOrganizerPhone': meetingOrganizerPhone,
      'meetingOrganizerImageUrl': meetingOrganizerImageUrl,
      'meetingManagerID': meetingManagerID,
      'meetingManagerName': meetingManagerName,
      'meetingManagerEmail': meetingManagerEmail,
      'meetingManagerPhone': meetingManagerPhone,
      'nookName': nookName,
      'nookID': nookID,
      'meetingImageUrl': meetingImageUrl,
      'isActive': isActive,
      'meetingWithTicket': meetingWithTicket,
      'participantList': participantList,
      'vipTicketPrice': vipTicketPrice,
      'regularTicketPrice': regularTicketPrice,
      'earlyBirdTicketPrice': earlyBirdTicketPrice,
      'additionalImageUrl': additionalImageUrl,
      'totalSeatingCapacity': totalSeatingCapacity,
      'meetingCategory': meetingCategory,
      'meetingTags': meetingTags,
      'meetingLocationLatitude': meetingLocationLatitude,
      'meetingLocationLongitude': meetingLocationLongitude,
    };
  }
}
