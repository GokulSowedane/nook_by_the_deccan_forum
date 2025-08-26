// services/auth_service.dart
import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  Future<void> signOut(context) async {
    try {
      // Sign out from Firebase
      await _auth.signOut();

      // Sign out from Google (if user signed in with Google)
      if (await _googleSignIn.isSignedIn()) {
        await _googleSignIn.signOut();
        //     await _googleSignIn.disconnect();
      }
    } catch (e) {
      log(e.toString());
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
      throw Exception('Error signing out: $e');
    }
  }
}
