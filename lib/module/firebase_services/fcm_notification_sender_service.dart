import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:nook_by_the_deccan_forum/module/firebase_services/firebase_service_access_token.dart';

class FcmNotificationSenderService {
  static const String _fcmUrl =
      'https://fcm.googleapis.com/v1/projects/nook-fff96/messages:send';
  final FirebaseServiceAccessToken _accessTokenService =
      FirebaseServiceAccessToken();

  /// Send FCM notification to a single device
  Future<bool> sendNotificationToDevice({
    required String fcmToken,
    required String title,
    required String body,
    Map<String, dynamic>? data,
  }) async {
    try {
      if (fcmToken.isEmpty) {
        log('FCM token is empty, skipping notification');
        return false;
      }

      final accessToken = await _accessTokenService.getAccessToken();
      if (accessToken.isEmpty) {
        log('Failed to get access token');
        return false;
      }

      final payload = {
        'message': {
          'token': fcmToken,
          'notification': {'title': title, 'body': body},
          'android': {
            'notification': {
              'channel_id': 'chat_notifications',
              'priority': 'high',
              'sound': 'default',
            },
          },
          'apns': {
            'payload': {
              'aps': {'sound': 'default', 'badge': 1},
            },
          },
          if (data != null) 'data': data,
        },
      };

      log('Sending FCM notification to token: ${fcmToken.substring(0, 20)}...');
      log('Payload: ${jsonEncode(payload)}');

      final response = await http.post(
        Uri.parse(_fcmUrl),
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(payload),
      );

      if (response.statusCode == 200) {
        log('FCM notification sent successfully');
        return true;
      } else {
        log(
          'Failed to send FCM notification: ${response.statusCode} - ${response.body}',
        );
        return false;
      }
    } catch (e) {
      log('Error sending FCM notification: $e');
      return false;
    }
  }

  /// Send FCM notification to multiple devices
  Future<bool> sendNotificationToMultipleDevices({
    required List<String> fcmTokens,
    required String title,
    required String body,
    Map<String, dynamic>? data,
  }) async {
    try {
      if (fcmTokens.isEmpty) {
        log('No FCM tokens provided, skipping notification');
        return false;
      }

      final accessToken = await _accessTokenService.getAccessToken();
      if (accessToken.isEmpty) {
        log('Failed to get access token');
        return false;
      }

      final payload = {
        'message': {
          'tokens': fcmTokens,
          'notification': {'title': title, 'body': body},
          'android': {
            'notification': {
              'channel_id': 'chat_notifications',
              'priority': 'high',
              'sound': 'default',
            },
          },
          'apns': {
            'payload': {
              'aps': {'sound': 'default', 'badge': 1},
            },
          },
          if (data != null) 'data': data,
        },
      };

      log('Sending FCM notification to ${fcmTokens.length} devices');

      final response = await http.post(
        Uri.parse(_fcmUrl),
        headers: {
          'Authorization': 'Bearer $accessToken',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(payload),
      );

      if (response.statusCode == 200) {
        log(
          'FCM notification sent successfully to ${fcmTokens.length} devices',
        );
        return true;
      } else {
        log(
          'Failed to send FCM notification: ${response.statusCode} - ${response.body}',
        );
        return false;
      }
    } catch (e) {
      log('Error sending FCM notification: $e');
      return false;
    }
  }

  /// Send chat notification specifically
  Future<bool> sendChatNotification({
    required String recipientFcmToken,
    required String senderName,
    required String message,
    required String chatId,
    required String nookId,
    required String senderId,
    String? senderAvatarUrl,
  }) async {
    log('Sending chat notification from $senderName to $recipientFcmToken');
    return await sendNotificationToDevice(
      fcmToken: recipientFcmToken,
      title: 'New message from $senderName',
      body: message.length > 50 ? '${message.substring(0, 50)}...' : message,
      data: {
        'type': 'chat_message',
        'chat_id': chatId,
        'nook_id': nookId,
        'user_id': senderId,
        'sender_name': senderName,
        'sender_avatar': senderAvatarUrl ?? '',
        'message': message,
        'screen': 'chat',
      },
    );
  }

  /// Send professional chat notification
  Future<bool> sendProfessionalChatNotification({
    required String recipientFcmToken,
    required String senderName,
    required String message,
    required String supportRequestId,
    required String nookId,
    required String senderId,
    String? senderAvatarUrl,
  }) async {
    log(
      'Sending professional chat notification from $senderName to $recipientFcmToken',
    );
    return await sendNotificationToDevice(
      fcmToken: recipientFcmToken,
      title: 'New professional chat message',
      body: message.length > 50 ? '${message.substring(0, 50)}...' : message,
      data: {
        'type': 'professional_chat',
        'support_request_id': supportRequestId,
        'nook_id': nookId,
        'user_id': senderId,
        'sender_name': senderName,
        'sender_avatar': senderAvatarUrl ?? '',
        'message': message,
        'screen': 'professional_chat',
      },
    );
  }
}
