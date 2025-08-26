// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

/// Model class for a purchase ticket, compatible with Firebase.
class PurchaseWorkshopTicketModel {
  final String docID;
  final String userUID;
  final String userName;
  final String userPhoneNumber;
  final String userEmail;
  final String userImageURL;

  final String workshopID;
  final String workshopName;
  final String workshopImageURL;
  final String workshopDiscription;
  final double workshopLocationLatitude;
  final double workshopLocationLongitude;
  final String workshopCategory;
  final DateTime workshopTime;
  final String workshopLocationName;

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
  PurchaseWorkshopTicketModel({
    required this.docID,
    required this.userUID,
    required this.userName,
    required this.userPhoneNumber,
    required this.userEmail,
    required this.userImageURL,
    required this.workshopID,
    required this.workshopName,
    required this.workshopImageURL,
    required this.workshopDiscription,
    required this.workshopLocationLatitude,
    required this.workshopLocationLongitude,
    required this.workshopCategory,
    required this.workshopTime,
    required this.workshopLocationName,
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

  PurchaseWorkshopTicketModel copyWith({
    String? docID,
    String? userUID,
    String? userName,
    String? userPhoneNumber,
    String? userEmail,
    String? userImageURL,
    String? workshopID,
    String? workshopName,
    String? workshopImageURL,
    String? workshopDiscription,
    double? workshopLocationLatitude,
    double? workshopLocationLongitude,
    String? workshopCategory,
    DateTime? workshopTime,
    String? workshopLocationName,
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
    return PurchaseWorkshopTicketModel(
      docID: docID ?? this.docID,
      userUID: userUID ?? this.userUID,
      userName: userName ?? this.userName,
      userPhoneNumber: userPhoneNumber ?? this.userPhoneNumber,
      userEmail: userEmail ?? this.userEmail,
      userImageURL: userImageURL ?? this.userImageURL,
      workshopID: workshopID ?? this.workshopID,
      workshopName: workshopName ?? this.workshopName,
      workshopImageURL: workshopImageURL ?? this.workshopImageURL,
      workshopDiscription: workshopDiscription ?? this.workshopDiscription,
      workshopLocationLatitude:
          workshopLocationLatitude ?? this.workshopLocationLatitude,
      workshopLocationLongitude:
          workshopLocationLongitude ?? this.workshopLocationLongitude,
      workshopCategory: workshopCategory ?? this.workshopCategory,
      workshopTime: workshopTime ?? this.workshopTime,
      workshopLocationName: workshopLocationName ?? this.workshopLocationName,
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
      'workshopID': workshopID,
      'workshopName': workshopName,
      'workshopImageURL': workshopImageURL,
      'workshopDiscription': workshopDiscription,
      'workshopLocationLatitude': workshopLocationLatitude,
      'workshopLocationLongitude': workshopLocationLongitude,
      'workshopCategory': workshopCategory,
      'workshopTime': workshopTime.millisecondsSinceEpoch,
      'workshopLocationName': workshopLocationName,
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

  factory PurchaseWorkshopTicketModel.fromMap(Map<String, dynamic> map) {
    return PurchaseWorkshopTicketModel(
      docID: map['docID'] as String,
      userUID: map['userUID'] as String,
      userName: map['userName'] as String,
      userPhoneNumber: map['userPhoneNumber'] as String,
      userEmail: map['userEmail'] as String,
      userImageURL: map['userImageURL'] as String,
      workshopID: map['workshopID'] as String,
      workshopName: map['workshopName'] as String,
      workshopImageURL: map['workshopImageURL'] as String,
      workshopDiscription: map['workshopDiscription'] as String,
      workshopLocationLatitude: map['workshopLocationLatitude'] as double,
      workshopLocationLongitude: map['workshopLocationLongitude'] as double,
      workshopCategory: map['workshopCategory'] as String,
      workshopTime: DateTime.fromMillisecondsSinceEpoch(
        map['workshopTime'] as int,
      ),
      workshopLocationName: map['workshopLocationName'] as String,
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

  factory PurchaseWorkshopTicketModel.fromJson(String source) =>
      PurchaseWorkshopTicketModel.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'PurchaseWorkshopTicketModel(docID: $docID, userUID: $userUID, userName: $userName, userPhoneNumber: $userPhoneNumber, userEmail: $userEmail, userImageURL: $userImageURL, workshopID: $workshopID, workshopName: $workshopName, workshopImageURL: $workshopImageURL, workshopDiscription: $workshopDiscription, workshopLocationLatitude: $workshopLocationLatitude, workshopLocationLongitude: $workshopLocationLongitude, workshopCategory: $workshopCategory, workshopTime: $workshopTime, workshopLocationName: $workshopLocationName, paymentMethod: $paymentMethod, transactionID: $transactionID, paymentStatus: $paymentStatus, ticketCategory: $ticketCategory, ticketNumber: $ticketNumber, ticketPrice: $ticketPrice, isFreeTicket: $isFreeTicket, purchaseTime: $purchaseTime, nookID: $nookID, ticketQrCodeURL: $ticketQrCodeURL, isTicketUsed: $isTicketUsed)';
  }

  @override
  bool operator ==(covariant PurchaseWorkshopTicketModel other) {
    if (identical(this, other)) return true;

    return other.docID == docID &&
        other.userUID == userUID &&
        other.userName == userName &&
        other.userPhoneNumber == userPhoneNumber &&
        other.userEmail == userEmail &&
        other.userImageURL == userImageURL &&
        other.workshopID == workshopID &&
        other.workshopName == workshopName &&
        other.workshopImageURL == workshopImageURL &&
        other.workshopDiscription == workshopDiscription &&
        other.workshopLocationLatitude == workshopLocationLatitude &&
        other.workshopLocationLongitude == workshopLocationLongitude &&
        other.workshopCategory == workshopCategory &&
        other.workshopTime == workshopTime &&
        other.workshopLocationName == workshopLocationName &&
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
        workshopID.hashCode ^
        workshopName.hashCode ^
        workshopImageURL.hashCode ^
        workshopDiscription.hashCode ^
        workshopLocationLatitude.hashCode ^
        workshopLocationLongitude.hashCode ^
        workshopCategory.hashCode ^
        workshopTime.hashCode ^
        workshopLocationName.hashCode ^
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
