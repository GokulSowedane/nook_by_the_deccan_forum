import 'dart:developer';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:nook_by_the_deccan_forum/module/drawer/chat/view/chat_listing_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/home/view/nook_home_page.dart';
import 'package:nook_by_the_deccan_forum/module/nook_home/nook_activities/industry_professionals/view/industy_professional_chat_page.dart';
import 'package:permission_handler/permission_handler.dart';

class FirebaseNotificationService {
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> requestNotificationPermission() async {
    NotificationSettings settings = await messaging.requestPermission(
      providesAppNotificationSettings: true,
      alert: true,
      announcement: true,
      badge: true,
      carPlay: true,
      criticalAlert: true,
      provisional: true,
      sound: true,
    );
    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      log("User allowed authorized push notification");
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      log("User allowed provisional  push notification");
    } else {
      Fluttertoast.showToast(
        msg: "please allow notification to get notified",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );

      Future.delayed(Duration(seconds: 2), () async {
        await openAppSettings();
      });
    }
  }

  Future<String> getDviceToken() async {
    try {
      // ignore: unused_local_variable
      NotificationSettings settings = await messaging.requestPermission(
        alert: true,
        announcement: true,
        badge: true,
        carPlay: true,
        criticalAlert: true,
        provisional: true,
        sound: true,
      );
      String? token = await messaging.getToken();

      return token!;
    } catch (e) {
      Fluttertoast.showToast(
        msg: e.toString(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.black,
        textColor: Colors.white,
        fontSize: 16.0,
      );
    }
    return '';
  }

  void initLocalNotification(
    BuildContext context,
    RemoteMessage message,
  ) async {
    var androidSetting = const AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    var iosSetting = const DarwinInitializationSettings();

    var initializationSettings = InitializationSettings(
      android: androidSetting,
      iOS: iosSetting,
    );
    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (payload) {
        handleMessage(context, message);
      },
    );
  }

  void firebaseInit(BuildContext context) async {
    FirebaseMessaging.onMessage.listen((message) {
      RemoteNotification? notification = message.notification;
      // ignore: unused_local_variable
      AndroidNotification? android = message.notification!.android;

      if (kDebugMode) {
        log("notification titile : ${notification!.title}");
        log("notification body : ${notification.body}");
      }
      if (Platform.isIOS) {
        iosMessage();
      }
      if (Platform.isAndroid) {
        // ignore: use_build_context_synchronously
        initLocalNotification(context, message);
        showNotification(message);
      }
    });
  }

  Future<void> showNotification(RemoteMessage message) async {
    // Determine channel ID based on notification type
    String channelId = 'default';
    String channelName = 'Default Notifications';

    if (message.data['type'] == 'chat_message' ||
        message.data['type'] == 'professional_chat') {
      channelId = 'chat_notifications';
      channelName = 'Chat Notifications';
    }

    AndroidNotificationChannel channel = AndroidNotificationChannel(
      channelId,
      channelName,
      importance: Importance.high,
      showBadge: true,
      playSound: true,
    );

    AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
          channel.id.toString(),
          channel.name.toString(),
          channelDescription: "channel description",
          importance: Importance.high,
          priority: Priority.high,
          playSound: true,
          sound: channel.sound,
        );
    DarwinNotificationDetails darwinNotificationDetails =
        const DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentBanner: true,
          presentSound: true,
        );
    NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
      iOS: darwinNotificationDetails,
    );
    Future.delayed(Duration.zero, () {
      _flutterLocalNotificationsPlugin.show(
        0,
        message.notification!.title,
        message.notification!.body,
        notificationDetails,
        payload: "nook_sample_test_data",
      );
    });
  }

  Future<void> setupInteractMessage(BuildContext context) async {
    //handling background and terminated state of app in notification

    //backgroud

    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      // ignore: use_build_context_synchronously
      handleMessage(context, message);
    });

    //treminated state of app

    FirebaseMessaging.instance.getInitialMessage().then((
      RemoteMessage? message,
    ) {
      if (message != null && message.data.isNotEmpty) {
        // ignore: use_build_context_synchronously
        handleMessage(context, message);
      }
    });
  }

  Future<void> handleMessage(
    // pages = [
    //   NookDetailsHomeFragment(
    //     nookId: nookId,
    //   ),
    //   EventsWidget(nookId: nookId),
    //   WorkshopWidget(
    //     nookId: nookId,
    //   ),
    //   FormalMeetingCalenderViewUserPage(
    //     nookId: nookId,
    //   )
    // ];
    BuildContext context,
    RemoteMessage message,
  ) async {
    String nookID = message.data['nook_id'] ?? '';
    log('nook id is===> $nookID');
    log("navigating to spesific page while clicking the push notification");

    // Handle different notification types
    if (message.data['type'] == 'professional_chat') {
      // Navigate to professional chat
      final supportRequestId = message.data['support_request_id'];
      final nookId = message.data['nook_id'];
      final userId = message.data['user_id'] ?? '';
      final userName = message.data['sender_name'] ?? '';
      final userAvatarUrl = message.data['sender_avatar'];

      if (supportRequestId != null && nookId != null) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) => IndustyProfessionalChatPage(
                  isProfessional:
                      false, // Assuming user is receiving the notification
                  supportRequestId: supportRequestId,
                  nookId: nookId,
                  userId: userId,
                  userName: userName,
                  userAvatarUrl: userAvatarUrl,
                ),
          ),
        );
      }
    } else if (message.data['screen'] == 'event') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => NookHomePage()),
      );
    } else if (message.data['screen'] == 'workshop') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => NookHomePage()),
      );
    } else if (message.data['screen'] == 'meeting') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => NookHomePage()),
      );
    } else if (message.data['screen'] == 'chat') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ChatListingPage()),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => NookHomePage()),
      );
    }
  }

  Future<void> iosMessage() async {
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
          alert: true,
          badge: true,
          sound: true,
        );
  }
}
