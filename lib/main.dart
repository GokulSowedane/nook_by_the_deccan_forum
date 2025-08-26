import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:nook_by_the_deccan_forum/app.dart';
import 'package:nook_by_the_deccan_forum/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase only once
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    print('Firebase initialized successfully');
  } catch (e) {
    if (e.toString().contains('duplicate-app')) {
      print('Firebase already initialized, continuing...');
    } else {
      print('Firebase initialization error: $e');
    }
  }

  // Initialize Firebase App Check
  try {
    await FirebaseAppCheck.instance.activate(
      androidProvider: AndroidProvider.debug, // for Android debug
      appleProvider: AppleProvider.debug, // for iOS debug
    );
    print('Firebase App Check activated successfully');
  } catch (e) {
    print('Firebase App Check activation error: $e');
  }

  runApp(const NookApp()); // Start the app from app.dart
}
