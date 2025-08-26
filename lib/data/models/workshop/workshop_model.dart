import 'package:cloud_firestore/cloud_firestore.dart';

class WorkshopModel {
  final String workshopID;
  final String workshopName;
  final String workshopDescription;
  final DateTime workshopDate;
  final DateTime workshopTime;
  final String workshopLocation;
  final String workshopOrganizerID;
  final String workshopOrganizerName;
  final String workshopOrganizerEmail;
  final String workshopOrganizerPhone;
  final String workshopOrganizerImageUrl;
  final String workshopManagerID;
  final String workshopManagerName;
  final String workshopManagerEmail;
  final String workshopManagerPhone;
  final String nookName;
  final String nookID;
  final String workshopImageUrl;
  final bool isActive;
  final bool workshopWithTicket;
  final List<String> participantList;
  final String vipTicketPrice;
  final String regularTicketPrice;
  final String earlyBirdTicketPrice;
  final List<String> additionalImageUrl;
  final String totalSeatingCapacity;
  final String workshopCategory;
  final List<String> workshopTags;
  final double workshopLocationLatitude;
  final double workshopLocationLongitude;

  WorkshopModel({
    required this.workshopID,
    required this.workshopName,
    required this.workshopDescription,
    required this.workshopDate,
    required this.workshopTime,
    required this.workshopLocation,
    required this.workshopOrganizerID,
    required this.workshopOrganizerName,
    required this.workshopOrganizerEmail,
    required this.workshopOrganizerPhone,
    required this.workshopOrganizerImageUrl,
    required this.workshopManagerID,
    required this.workshopManagerName,
    required this.workshopManagerEmail,
    required this.workshopManagerPhone,
    required this.nookName,
    required this.nookID,
    required this.workshopImageUrl,
    required this.isActive,
    required this.workshopWithTicket,
    required this.participantList,
    required this.vipTicketPrice,
    required this.regularTicketPrice,
    required this.earlyBirdTicketPrice,
    required this.additionalImageUrl,
    required this.totalSeatingCapacity,
    required this.workshopCategory,
    required this.workshopTags,
    required this.workshopLocationLatitude,
    required this.workshopLocationLongitude,
  });

  factory WorkshopModel.fromMap(Map<String, dynamic> map) {
    return WorkshopModel(
      workshopID: map['workshopID'] ?? '',
      workshopName: map['workshopName'] ?? '',
      workshopDescription: map['workshopDescription'] ?? '',
      workshopDate: (map['workshopDate'] as Timestamp).toDate(),
      workshopTime: (map['workshopTime'] as Timestamp).toDate(),
      workshopLocation: map['workshopLocation'] ?? '',
      workshopOrganizerID: map['workshopOrganizerID'] ?? '',
      workshopOrganizerName: map['workshopOrganizerName'] ?? '',
      workshopOrganizerEmail: map['workshopOrganizerEmail'] ?? '',
      workshopOrganizerPhone: map['workshopOrganizerPhone'] ?? '',
      workshopOrganizerImageUrl: map['workshopOrganizerImageUrl'] ?? '',
      workshopManagerID: map['workshopManagerID'] ?? '',
      workshopManagerName: map['workshopManagerName'] ?? '',
      workshopManagerEmail: map['workshopManagerEmail'] ?? '',
      workshopManagerPhone: map['workshopManagerPhone'] ?? '',
      nookName: map['nookName'] ?? '',
      nookID: map['nookID'] ?? '',
      workshopImageUrl: map['workshopImageUrl'] ?? '',
      isActive: map['isActive'] ?? false,
      workshopWithTicket: map['workshopWithTicket'] ?? false,
      participantList: List<String>.from(map['participantList'] ?? []),
      vipTicketPrice: map['vipTicketPrice'] ?? '',
      regularTicketPrice: map['regularTicketPrice'] ?? '',
      earlyBirdTicketPrice: map['earlyBirdTicketPrice'] ?? '',
      additionalImageUrl: List<String>.from(map['additionalImageUrl'] ?? []),
      totalSeatingCapacity: map['totalSeatingCapacity'] ?? '',
      workshopCategory: map['workshopCategory'] ?? '',
      workshopTags: List<String>.from(map['workshopTags'] ?? []),
      workshopLocationLatitude:
          (map['workshopLocationLatitude'] as num?)?.toDouble() ?? 0.0,
      workshopLocationLongitude:
          (map['workshopLocationLongitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'workshopID': workshopID,
      'workshopName': workshopName,
      'workshopDescription': workshopDescription,
      'workshopDate': Timestamp.fromDate(workshopDate),
      'workshopTime': Timestamp.fromDate(workshopTime),
      'workshopLocation': workshopLocation,
      'workshopOrganizerID': workshopOrganizerID,
      'workshopOrganizerName': workshopOrganizerName,
      'workshopOrganizerEmail': workshopOrganizerEmail,
      'workshopOrganizerPhone': workshopOrganizerPhone,
      'workshopOrganizerImageUrl': workshopOrganizerImageUrl,
      'workshopManagerID': workshopManagerID,
      'workshopManagerName': workshopManagerName,
      'workshopManagerEmail': workshopManagerEmail,
      'workshopManagerPhone': workshopManagerPhone,
      'nookName': nookName,
      'nookID': nookID,
      'workshopImageUrl': workshopImageUrl,
      'isActive': isActive,
      'workshopWithTicket': workshopWithTicket,
      'participantList': participantList,
      'vipTicketPrice': vipTicketPrice,
      'regularTicketPrice': regularTicketPrice,
      'earlyBirdTicketPrice': earlyBirdTicketPrice,
      'additionalImageUrl': additionalImageUrl,
      'totalSeatingCapacity': totalSeatingCapacity,
      'workshopCategory': workshopCategory,
      'workshopTags': workshopTags,
      'workshopLocationLatitude': workshopLocationLatitude,
      'workshopLocationLongitude': workshopLocationLongitude,
    };
  }
}
