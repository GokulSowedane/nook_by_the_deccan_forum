import 'dart:convert';
import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:nook_by_the_deccan_forum/data/models/chat/chat_message_model.dart';
import 'package:nook_by_the_deccan_forum/data/models/user/user_model.dart';
import 'package:nook_by_the_deccan_forum/module/firebase_services/firebase_service_access_token.dart';

class ChatPushNotification {
  sendNotificationforChat({
    required String reciverFCMtoken,
    required String nonEncryptedMessage,
    required String chatroomID,
    required ChatMessageModel message,
    required UserProfileModel senderdata,
    required String nookid,
  }) async {
    final String serverAccessKeyToken =
        await FirebaseServiceAccessToken().getAccessToken();

    String firebaseCloudMessageEndPoint =
        'https://fcm.googleapis.com/v1/projects/nook-fff96/messages:send';
    log(senderdata.groupId.toString());
    final Map<String, dynamic> testMessage = {
      "message": {
        "token": reciverFCMtoken,
        "notification": {
          "body": nonEncryptedMessage,
          "title": "${senderdata.firstName}  ${senderdata.lastName}",
        },
        "data": {"nook_id": nookid, "screen": 'chat'},
      },
    };

    try {
      final http.Response response = await http.post(
        Uri.parse(firebaseCloudMessageEndPoint),
        headers: <String, String>{
          'Content-type': 'application/json',
          'Authorization': 'Bearer $serverAccessKeyToken',
        },
        body: jsonEncode(testMessage),
      );

      if (response.statusCode == 200) {
        log(" send Push Notification  sucess${response.body.toString()}");
      } else {
        log("Failded to send Push Notification ${response.body}");
      }
    } on FirebaseException catch (e) {
      Fluttertoast.showToast(
        msg: e.toString(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    }
  }
}
