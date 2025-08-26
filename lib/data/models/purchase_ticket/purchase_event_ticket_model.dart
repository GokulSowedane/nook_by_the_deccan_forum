// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

/// Model class for a purchase ticket, compatible with Firebase.
class PurchaseEventTicketModel {
  final String docID;
  final String userUID;
  final String userName;
  final String userPhoneNumber;
  final String userEmail;
  final String userImageURL;

  final String eventID;
  final String eventName;
  final String eventImageURL;
  final String eventDiscription;
  final double eventLocationLatitude;
  final double eventLocationLongitude;
  final String eventCategory;
  final DateTime eventTime;
  final String eventLocationName;

  final String paymentMethod;
  final String transactionID;
  final String paymentStatus;
  final String ticketCategory;
  final String ticketNumber;
  final double ticketPrice;
  final bool isFreeTicket;
  final DateTime purchaseTime;
  final String nookID;

  final String ticketQrCodeURL;
  final bool isTicketUsed;
  PurchaseEventTicketModel({
    required this.docID,
    required this.userUID,
    required this.userName,
    required this.userPhoneNumber,
    required this.userEmail,
    required this.userImageURL,
    required this.eventID,
    required this.eventName,
    required this.eventImageURL,
    required this.eventDiscription,
    required this.eventLocationLatitude,
    required this.eventLocationLongitude,
    required this.eventCategory,
    required this.eventTime,
    required this.eventLocationName,
    required this.paymentMethod,
    required this.transactionID,
    required this.paymentStatus,
    required this.ticketCategory,
    required this.ticketNumber,
    required this.ticketPrice,
    required this.isFreeTicket,
    required this.purchaseTime,
    required this.nookID,
    required this.ticketQrCodeURL,
    required this.isTicketUsed,
  });

  PurchaseEventTicketModel copyWith({
    String? docID,
    String? userUID,
    String? userName,
    String? userPhoneNumber,
    String? userEmail,
    String? userImageURL,
    String? eventID,
    String? eventName,
    String? eventImageURL,
    String? eventDiscription,
    double? eventLocationLatitude,
    double? eventLocationLongitude,
    String? eventCategory,
    DateTime? eventTime,
    String? eventLocationName,
    String? paymentMethod,
    String? transactionID,
    String? paymentStatus,
    String? ticketCategory,
    String? ticketNumber,
    double? ticketPrice,
    bool? isFreeTicket,
    DateTime? purchaseTime,
    String? nookID,
    String? ticketQrCodeURL,
    bool? isTicketUsed,
  }) {
    return PurchaseEventTicketModel(
      docID: docID ?? this.docID,
      userUID: userUID ?? this.userUID,
      userName: userName ?? this.userName,
      userPhoneNumber: userPhoneNumber ?? this.userPhoneNumber,
      userEmail: userEmail ?? this.userEmail,
      userImageURL: userImageURL ?? this.userImageURL,
      eventID: eventID ?? this.eventID,
      eventName: eventName ?? this.eventName,
      eventImageURL: eventImageURL ?? this.eventImageURL,
      eventDiscription: eventDiscription ?? this.eventDiscription,
      eventLocationLatitude:
          eventLocationLatitude ?? this.eventLocationLatitude,
      eventLocationLongitude:
          eventLocationLongitude ?? this.eventLocationLongitude,
      eventCategory: eventCategory ?? this.eventCategory,
      eventTime: eventTime ?? this.eventTime,
      eventLocationName: eventLocationName ?? this.eventLocationName,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      transactionID: transactionID ?? this.transactionID,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      ticketCategory: ticketCategory ?? this.ticketCategory,
      ticketNumber: ticketNumber ?? this.ticketNumber,
      ticketPrice: ticketPrice ?? this.ticketPrice,
      isFreeTicket: isFreeTicket ?? this.isFreeTicket,
      purchaseTime: purchaseTime ?? this.purchaseTime,
      nookID: nookID ?? this.nookID,
      ticketQrCodeURL: ticketQrCodeURL ?? this.ticketQrCodeURL,
      isTicketUsed: isTicketUsed ?? this.isTicketUsed,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'docID': docID,
      'userUID': userUID,
      'userName': userName,
      'userPhoneNumber': userPhoneNumber,
      'userEmail': userEmail,
      'userImageURL': userImageURL,
      'eventID': eventID,
      'eventName': eventName,
      'eventImageURL': eventImageURL,
      'eventDiscription': eventDiscription,
      'eventLocationLatitude': eventLocationLatitude,
      'eventLocationLongitude': eventLocationLongitude,
      'eventCategory': eventCategory,
      'eventTime': eventTime.millisecondsSinceEpoch,
      'eventLocationName': eventLocationName,
      'paymentMethod': paymentMethod,
      'transactionID': transactionID,
      'paymentStatus': paymentStatus,
      'ticketCategory': ticketCategory,
      'ticketNumber': ticketNumber,
      'ticketPrice': ticketPrice,
      'isFreeTicket': isFreeTicket,
      'purchaseTime': purchaseTime.millisecondsSinceEpoch,
      'nookID': nookID,
      'ticketQrCodeURL': ticketQrCodeURL,
      'isTicketUsed': isTicketUsed,
    };
  }

  factory PurchaseEventTicketModel.fromMap(Map<String, dynamic> map) {
    return PurchaseEventTicketModel(
      docID: map['docID'] as String,
      userUID: map['userUID'] as String,
      userName: map['userName'] as String,
      userPhoneNumber: map['userPhoneNumber'] as String,
      userEmail: map['userEmail'] as String,
      userImageURL: map['userImageURL'] as String,
      eventID: map['eventID'] as String,
      eventName: map['eventName'] as String,
      eventImageURL: map['eventImageURL'] as String,
      eventDiscription: map['eventDiscription'] as String,
      eventLocationLatitude: map['eventLocationLatitude'] as double,
      eventLocationLongitude: map['eventLocationLongitude'] as double,
      eventCategory: map['eventCategory'] as String,
      eventTime: DateTime.fromMillisecondsSinceEpoch(map['eventTime'] as int),
      eventLocationName: map['eventLocationName'] as String,
      paymentMethod: map['paymentMethod'] as String,
      transactionID: map['transactionID'] as String,
      paymentStatus: map['paymentStatus'] as String,
      ticketCategory: map['ticketCategory'] as String,
      ticketNumber: map['ticketNumber'] as String,
      ticketPrice: map['ticketPrice'] as double,
      isFreeTicket: map['isFreeTicket'] as bool,
      purchaseTime: DateTime.fromMillisecondsSinceEpoch(
        map['purchaseTime'] as int,
      ),
      nookID: map['nookID'] as String,
      ticketQrCodeURL: map['ticketQrCodeURL'] as String,
      isTicketUsed: map['isTicketUsed'] as bool,
    );
  }

  String toJson() => json.encode(toMap());

  factory PurchaseEventTicketModel.fromJson(String source) =>
      PurchaseEventTicketModel.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'PurchaseEventTicketModel(docID: $docID, userUID: $userUID, userName: $userName, userPhoneNumber: $userPhoneNumber, userEmail: $userEmail, userImageURL: $userImageURL, eventID: $eventID, eventName: $eventName, eventImageURL: $eventImageURL, eventDiscription: $eventDiscription, eventLocationLatitude: $eventLocationLatitude, eventLocationLongitude: $eventLocationLongitude, eventCategory: $eventCategory, eventTime: $eventTime, eventLocationName: $eventLocationName, paymentMethod: $paymentMethod, transactionID: $transactionID, paymentStatus: $paymentStatus, ticketCategory: $ticketCategory, ticketNumber: $ticketNumber, ticketPrice: $ticketPrice, isFreeTicket: $isFreeTicket, purchaseTime: $purchaseTime, nookID: $nookID, ticketQrCodeURL: $ticketQrCodeURL, isTicketUsed: $isTicketUsed)';
  }

  @override
  bool operator ==(covariant PurchaseEventTicketModel other) {
    if (identical(this, other)) return true;

    return other.docID == docID &&
        other.userUID == userUID &&
        other.userName == userName &&
        other.userPhoneNumber == userPhoneNumber &&
        other.userEmail == userEmail &&
        other.userImageURL == userImageURL &&
        other.eventID == eventID &&
        other.eventName == eventName &&
        other.eventImageURL == eventImageURL &&
        other.eventDiscription == eventDiscription &&
        other.eventLocationLatitude == eventLocationLatitude &&
        other.eventLocationLongitude == eventLocationLongitude &&
        other.eventCategory == eventCategory &&
        other.eventTime == eventTime &&
        other.eventLocationName == eventLocationName &&
        other.paymentMethod == paymentMethod &&
        other.transactionID == transactionID &&
        other.paymentStatus == paymentStatus &&
        other.ticketCategory == ticketCategory &&
        other.ticketNumber == ticketNumber &&
        other.ticketPrice == ticketPrice &&
        other.isFreeTicket == isFreeTicket &&
        other.purchaseTime == purchaseTime &&
        other.nookID == nookID &&
        other.ticketQrCodeURL == ticketQrCodeURL &&
        other.isTicketUsed == isTicketUsed;
  }

  @override
  int get hashCode {
    return docID.hashCode ^
        userUID.hashCode ^
        userName.hashCode ^
        userPhoneNumber.hashCode ^
        userEmail.hashCode ^
        userImageURL.hashCode ^
        eventID.hashCode ^
        eventName.hashCode ^
        eventImageURL.hashCode ^
        eventDiscription.hashCode ^
        eventLocationLatitude.hashCode ^
        eventLocationLongitude.hashCode ^
        eventCategory.hashCode ^
        eventTime.hashCode ^
        eventLocationName.hashCode ^
        paymentMethod.hashCode ^
        transactionID.hashCode ^
        paymentStatus.hashCode ^
        ticketCategory.hashCode ^
        ticketNumber.hashCode ^
        ticketPrice.hashCode ^
        isFreeTicket.hashCode ^
        purchaseTime.hashCode ^
        nookID.hashCode ^
        ticketQrCodeURL.hashCode ^
        isTicketUsed.hashCode;
  }
}
