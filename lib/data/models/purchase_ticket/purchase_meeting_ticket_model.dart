// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

/// Model class for a purchase ticket, compatible with Firebase.
class PurchaseMeetingTicketModel {
  final String docID;
  final String userUID;
  final String userName;
  final String userPhoneNumber;
  final String userEmail;
  final String userImageURL;

  final String meetingID;
  final String meetingName;
  final String meetingImageURL;
  final String meetingDiscription;
  final double meetingLocationLatitude;
  final double meetingLocationLongitude;
  final String meetingCategory;
  final DateTime meetingTime;
  final String meetingLocationName;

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
  PurchaseMeetingTicketModel({
    required this.docID,
    required this.userUID,
    required this.userName,
    required this.userPhoneNumber,
    required this.userEmail,
    required this.userImageURL,
    required this.meetingID,
    required this.meetingName,
    required this.meetingImageURL,
    required this.meetingDiscription,
    required this.meetingLocationLatitude,
    required this.meetingLocationLongitude,
    required this.meetingCategory,
    required this.meetingTime,
    required this.meetingLocationName,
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

  PurchaseMeetingTicketModel copyWith({
    String? docID,
    String? userUID,
    String? userName,
    String? userPhoneNumber,
    String? userEmail,
    String? userImageURL,
    String? meetingID,
    String? meetingName,
    String? meetingImageURL,
    String? meetingDiscription,
    double? meetingLocationLatitude,
    double? meetingLocationLongitude,
    String? meetingCategory,
    DateTime? meetingTime,
    String? meetingLocationName,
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
    return PurchaseMeetingTicketModel(
      docID: docID ?? this.docID,
      userUID: userUID ?? this.userUID,
      userName: userName ?? this.userName,
      userPhoneNumber: userPhoneNumber ?? this.userPhoneNumber,
      userEmail: userEmail ?? this.userEmail,
      userImageURL: userImageURL ?? this.userImageURL,
      meetingID: meetingID ?? this.meetingID,
      meetingName: meetingName ?? this.meetingName,
      meetingImageURL: meetingImageURL ?? this.meetingImageURL,
      meetingDiscription: meetingDiscription ?? this.meetingDiscription,
      meetingLocationLatitude:
          meetingLocationLatitude ?? this.meetingLocationLatitude,
      meetingLocationLongitude:
          meetingLocationLongitude ?? this.meetingLocationLongitude,
      meetingCategory: meetingCategory ?? this.meetingCategory,
      meetingTime: meetingTime ?? this.meetingTime,
      meetingLocationName: meetingLocationName ?? this.meetingLocationName,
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
      'meetingID': meetingID,
      'meetingName': meetingName,
      'meetingImageURL': meetingImageURL,
      'meetingDiscription': meetingDiscription,
      'meetingLocationLatitude': meetingLocationLatitude,
      'meetingLocationLongitude': meetingLocationLongitude,
      'meetingCategory': meetingCategory,
      'meetingTime': meetingTime.millisecondsSinceEpoch,
      'meetingLocationName': meetingLocationName,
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

  factory PurchaseMeetingTicketModel.fromMap(Map<String, dynamic> map) {
    return PurchaseMeetingTicketModel(
      docID: map['docID'] as String,
      userUID: map['userUID'] as String,
      userName: map['userName'] as String,
      userPhoneNumber: map['userPhoneNumber'] as String,
      userEmail: map['userEmail'] as String,
      userImageURL: map['userImageURL'] as String,
      meetingID: map['meetingID'] as String,
      meetingName: map['meetingName'] as String,
      meetingImageURL: map['meetingImageURL'] as String,
      meetingDiscription: map['meetingDiscription'] as String,
      meetingLocationLatitude: map['meetingLocationLatitude'] as double,
      meetingLocationLongitude: map['meetingLocationLongitude'] as double,
      meetingCategory: map['meetingCategory'] as String,
      meetingTime: DateTime.fromMillisecondsSinceEpoch(
        map['meetingTime'] as int,
      ),
      meetingLocationName: map['meetingLocationName'] as String,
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

  factory PurchaseMeetingTicketModel.fromJson(String source) =>
      PurchaseMeetingTicketModel.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'PurchaseMeetingTicketModel(docID: $docID, userUID: $userUID, userName: $userName, userPhoneNumber: $userPhoneNumber, userEmail: $userEmail, userImageURL: $userImageURL, meetingID: $meetingID, meetingName: $meetingName, meetingImageURL: $meetingImageURL, meetingDiscription: $meetingDiscription, meetingLocationLatitude: $meetingLocationLatitude, meetingLocationLongitude: $meetingLocationLongitude, meetingCategory: $meetingCategory, meetingTime: $meetingTime, meetingLocationName: $meetingLocationName, paymentMethod: $paymentMethod, transactionID: $transactionID, paymentStatus: $paymentStatus, ticketCategory: $ticketCategory, ticketNumber: $ticketNumber, ticketPrice: $ticketPrice, isFreeTicket: $isFreeTicket, purchaseTime: $purchaseTime, nookID: $nookID, ticketQrCodeURL: $ticketQrCodeURL, isTicketUsed: $isTicketUsed)';
  }

  @override
  bool operator ==(covariant PurchaseMeetingTicketModel other) {
    if (identical(this, other)) return true;

    return other.docID == docID &&
        other.userUID == userUID &&
        other.userName == userName &&
        other.userPhoneNumber == userPhoneNumber &&
        other.userEmail == userEmail &&
        other.userImageURL == userImageURL &&
        other.meetingID == meetingID &&
        other.meetingName == meetingName &&
        other.meetingImageURL == meetingImageURL &&
        other.meetingDiscription == meetingDiscription &&
        other.meetingLocationLatitude == meetingLocationLatitude &&
        other.meetingLocationLongitude == meetingLocationLongitude &&
        other.meetingCategory == meetingCategory &&
        other.meetingTime == meetingTime &&
        other.meetingLocationName == meetingLocationName &&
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
        meetingID.hashCode ^
        meetingName.hashCode ^
        meetingImageURL.hashCode ^
        meetingDiscription.hashCode ^
        meetingLocationLatitude.hashCode ^
        meetingLocationLongitude.hashCode ^
        meetingCategory.hashCode ^
        meetingTime.hashCode ^
        meetingLocationName.hashCode ^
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
