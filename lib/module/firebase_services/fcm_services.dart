import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';

class FcmServices {
  static void firebaseinit() {
    FirebaseMessaging.onMessage.listen((message) {
      log(message.notification!.title.toString());
      log(message.notification!.body.toString());
    });
  }
}
