# FCM Notification System for Professional Chat

## Overview

This document explains how the Firebase Cloud Messaging (FCM) notification system works in the professional chat feature of the Nook app.

## Components

### 1. FCM Notification Sender Service
**File**: `lib/module/firebase_services/fcm_notification_sender_service.dart`

This service handles sending push notifications to both users and professionals.

#### Key Methods:
- `sendNotificationToDevice()` - Send notification to a single device
- `sendNotificationToMultipleDevices()` - Send notification to multiple devices
- `sendChatNotification()` - Send regular chat notifications
- `sendProfessionalChatNotification()` - Send professional chat notifications

### 2. Firebase Service Access Token
**File**: `lib/module/firebase_services/firebase_service_access_token.dart`

Handles authentication with Firebase using service account credentials.

### 3. Firebase Notification Service
**File**: `lib/module/firebase_services/firebase_notification_service.dart`

Handles receiving and processing incoming FCM notifications.

### 4. Professional Chat Page
**File**: `lib/module/nook_home/nook_activities/industry_professionals/view/industy_professional_chat_page.dart`

The chat interface that sends notifications when messages are sent.

## How It Works

### 1. FCM Token Storage
- **Users**: FCM tokens are stored in the `users` collection in the `fcmToken` field
- **Professionals**: FCM tokens are stored in the `industry Professionals` subcollection in the `fcmToken` field

### 2. Token Loading
When the chat page loads:
1. Loads support request details from `askForProfessionalSupport` collection
2. Extracts professional and user FCM tokens
3. If professional token is missing, loads it from the `industry Professionals` collection
4. If user token is missing, loads it from the `users` collection

### 3. Notification Sending
When a message is sent:
1. Message is saved to Firebase Realtime Database
2. FCM notification is sent to the recipient
3. Notification includes:
   - Title: "New professional chat message"
   - Body: First 50 characters of the message
   - Data: Support request ID, nook ID, sender details, etc.

### 4. Notification Receiving
When a notification is received:
1. Firebase Notification Service processes the notification
2. If it's a professional chat notification, navigates to the chat page
3. Uses the data payload to open the correct chat session

## Data Flow

```
User sends message
    ↓
Save to Firebase Realtime Database
    ↓
Load recipient FCM token
    ↓
Send FCM notification via HTTP API
    ↓
Recipient receives notification
    ↓
Tap notification → Open chat page
```

## Configuration

### Firebase Project
- Project ID: `nook-fff96`
- Service Account: `pushnotification@nook-fff96.iam.gserviceaccount.com`

### Notification Channels
- **Default**: `default` - For general notifications
- **Chat**: `chat_notifications` - For chat-related notifications

### Required Permissions
- Android: `android.permission.INTERNET`
- iOS: Push notification capability

## Testing

To test the FCM notification system:

1. Ensure both users have valid FCM tokens
2. Send a message in the professional chat
3. Check console logs for FCM sending status
4. Verify notification is received on the other device
5. Test notification tap navigation

## Error Handling

The system includes comprehensive error handling:
- Empty FCM token checks
- Network error handling
- Firebase API error responses
- Detailed logging for debugging

## Security

- Uses Firebase service account for authentication
- FCM tokens are validated before sending
- All API calls use HTTPS
- Access tokens are obtained securely

## Troubleshooting

### Common Issues:
1. **Empty FCM tokens**: Check if users have granted notification permissions
2. **Authentication errors**: Verify service account credentials
3. **Network errors**: Check internet connectivity
4. **Navigation issues**: Ensure notification data payload is correct

### Debug Logs:
The system provides detailed logging:
- FCM token loading status
- Notification sending attempts
- Success/failure results
- Error details

## Future Enhancements

1. **Message encryption**: Add end-to-end encryption for messages
2. **Read receipts**: Track message read status
3. **Typing indicators**: Show when someone is typing
4. **Message reactions**: Add emoji reactions to messages
5. **File sharing**: Support for image and document sharing 