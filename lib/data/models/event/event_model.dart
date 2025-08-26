import 'package:cloud_firestore/cloud_firestore.dart';

class EventModel {
  final String eventID;
  final String eventName;
  final String eventDescription;
  final DateTime eventDate;
  final DateTime eventTime;
  final String eventLocation;
  final String eventOrganizerID;
  final String eventOrganizerName;
  final String eventOrganizerEmail;
  final String eventOrganizerPhone;
  final String eventOrganizerImageUrl;
  final String eventManagerID;
  final String eventManagerName;
  final String eventManagerEmail;
  final String eventManagerPhone;
  final String nookName;
  final String nookID;
  final String eventImageUrl;
  final bool isActive;
  final bool eventWithTicket;
  final List<String> participantList;
  final String vipTicketPrice;
  final String regularTicketPrice;
  final String earlyBirdTicketPrice;
  final List<String> additionalImageUrl;
  final String totalSeatingCapacity;
  final String eventCategory;
  final List<String> eventTags;
  final double eventLocationLatitude;
  final double eventLocationLongitude;

  EventModel({
    required this.eventID,
    required this.eventName,
    required this.eventDescription,
    required this.eventDate,
    required this.eventTime,
    required this.eventLocation,
    required this.eventOrganizerID,
    required this.eventOrganizerName,
    required this.eventOrganizerEmail,
    required this.eventOrganizerPhone,
    required this.eventOrganizerImageUrl,
    required this.eventManagerID,
    required this.eventManagerName,
    required this.eventManagerEmail,
    required this.eventManagerPhone,
    required this.nookName,
    required this.nookID,
    required this.eventImageUrl,
    required this.isActive,
    required this.eventWithTicket,
    required this.participantList,
    required this.vipTicketPrice,
    required this.regularTicketPrice,
    required this.earlyBirdTicketPrice,
    required this.additionalImageUrl,
    required this.totalSeatingCapacity,
    required this.eventCategory,
    required this.eventTags,
    required this.eventLocationLatitude,
    required this.eventLocationLongitude,
  });

  factory EventModel.fromMap(Map<String, dynamic> map) {
    return EventModel(
      eventID: map['eventID'] ?? '',
      eventName: map['eventName'] ?? '',
      eventDescription: map['eventDescription'] ?? '',
      eventDate: (map['eventDate'] as Timestamp).toDate(),
      eventTime: (map['eventTime'] as Timestamp).toDate(),
      eventLocation: map['eventLocation'] ?? '',
      eventOrganizerID: map['eventOrganizerID'] ?? '',
      eventOrganizerName: map['eventOrganizerName'] ?? '',
      eventOrganizerEmail: map['eventOrganizerEmail'] ?? '',
      eventOrganizerPhone: map['eventOrganizerPhone'] ?? '',
      eventOrganizerImageUrl: map['eventOrganizerImageUrl'] ?? '',
      eventManagerID: map['eventManagerID'] ?? '',
      eventManagerName: map['eventManagerName'] ?? '',
      eventManagerEmail: map['eventManagerEmail'] ?? '',
      eventManagerPhone: map['eventManagerPhone'] ?? '',
      nookName: map['nookName'] ?? '',
      nookID: map['nookID'] ?? '',
      eventImageUrl: map['eventImageUrl'] ?? '',
      isActive: map['isActive'] ?? false,
      eventWithTicket: map['eventWithTicket'] ?? false,
      participantList: List<String>.from(map['participantList'] ?? []),
      vipTicketPrice: map['vipTicketPrice'] ?? '',
      regularTicketPrice: map['regularTicketPrice'] ?? '',
      earlyBirdTicketPrice: map['earlyBirdTicketPrice'] ?? '',
      additionalImageUrl: List<String>.from(map['additionalImageUrl'] ?? []),
      totalSeatingCapacity: map['totalSeatingCapacity'] ?? '',
      eventCategory: map['eventCategory'] ?? '',
      eventTags: List<String>.from(map['eventTags'] ?? []),
      eventLocationLatitude:
          (map['eventLocationLatitude'] as num?)?.toDouble() ?? 0.0,
      eventLocationLongitude:
          (map['eventLocationLongitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'eventID': eventID,
      'eventName': eventName,
      'eventDescription': eventDescription,
      'eventDate': Timestamp.fromDate(eventDate),
      'eventTime': Timestamp.fromDate(eventTime),
      'eventLocation': eventLocation,
      'eventOrganizerID': eventOrganizerID,
      'eventOrganizerName': eventOrganizerName,
      'eventOrganizerEmail': eventOrganizerEmail,
      'eventOrganizerPhone': eventOrganizerPhone,
      'eventOrganizerImageUrl': eventOrganizerImageUrl,
      'eventManagerID': eventManagerID,
      'eventManagerName': eventManagerName,
      'eventManagerEmail': eventManagerEmail,
      'eventManagerPhone': eventManagerPhone,
      'nookName': nookName,
      'nookID': nookID,
      'eventImageUrl': eventImageUrl,
      'isActive': isActive,
      'eventWithTicket': eventWithTicket,
      'participantList': participantList,
      'vipTicketPrice': vipTicketPrice,
      'regularTicketPrice': regularTicketPrice,
      'earlyBirdTicketPrice': earlyBirdTicketPrice,
      'additionalImageUrl': additionalImageUrl,
      'totalSeatingCapacity': totalSeatingCapacity,
      'eventCategory': eventCategory,
      'eventTags': eventTags,
      'eventLocationLatitude': eventLocationLatitude,
      'eventLocationLongitude': eventLocationLongitude,
    };
  }
}
