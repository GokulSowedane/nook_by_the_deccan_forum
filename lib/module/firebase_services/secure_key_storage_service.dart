import 'dart:convert';
import 'dart:developer';
import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:pointycastle/asymmetric/api.dart';

class SecureKeyStorageService {
  // Initialize FlutterSecureStorage
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  // Convert BigInt to Uint8List
  Uint8List _bigIntToUint8List(BigInt bigInt) {
    var hex = bigInt.toRadixString(16);
    if (hex.length % 2 != 0) {
      hex = '0$hex'; // Ensure even length
    }
    final result = Uint8List(hex.length ~/ 2);
    for (var i = 0; i < hex.length; i += 2) {
      result[i ~/ 2] = int.parse(hex.substring(i, i + 2), radix: 16);
    }
    return result;
  }

  // Convert Uint8List to BigInt
  BigInt _uint8ListToBigInt(Uint8List bytes) {
    final hex =
        bytes.map((byte) => byte.toRadixString(16).padLeft(2, '0')).join();
    return BigInt.parse(hex, radix: 16);
  }

  // Encode RSAPrivateKey to a string
  String _encodeRSAPrivateKey(RSAPrivateKey privateKey) {
    final modulusBytes = _bigIntToUint8List(privateKey.modulus!);
    final exponentBytes = _bigIntToUint8List(privateKey.privateExponent!);
    final pBytes = _bigIntToUint8List(privateKey.p!);
    final qBytes = _bigIntToUint8List(privateKey.q!);

    final modulusBase64 = base64.encode(modulusBytes);
    final exponentBase64 = base64.encode(exponentBytes);
    final pBase64 = base64.encode(pBytes);
    final qBase64 = base64.encode(qBytes);

    return '$modulusBase64:$exponentBase64:$pBase64:$qBase64';
  }

  // Decode RSAPrivateKey from a string
  RSAPrivateKey _decodeRSAPrivateKey(String encodedKey) {
    final parts = encodedKey.split(':');
    final modulusBytes = base64.decode(parts[0]);
    final exponentBytes = base64.decode(parts[1]);
    final pBytes = base64.decode(parts[2]);
    final qBytes = base64.decode(parts[3]);

    final modulus = _uint8ListToBigInt(Uint8List.fromList(modulusBytes));
    final privateExponent = _uint8ListToBigInt(
      Uint8List.fromList(exponentBytes),
    );
    final p = _uint8ListToBigInt(Uint8List.fromList(pBytes));
    final q = _uint8ListToBigInt(Uint8List.fromList(qBytes));

    return RSAPrivateKey(modulus, privateExponent, p, q);
  }

  // Store the private key securely
  Future<void> storePrivateKey(RSAPrivateKey privateKey) async {
    try {
      await deletePrivateKey();
      final encodedKey = _encodeRSAPrivateKey(privateKey);
      await _storage.write(key: 'privateKey', value: encodedKey);
      log("key stored to device");
    } catch (e) {
      log("someting went wrong while store the private key");
    }
  }

  // Retrieve the private key securely
  Future<RSAPrivateKey?> getPrivateKey() async {
    final encodedKey = await _storage.read(key: 'privateKey');
    if (encodedKey != null) {
      return _decodeRSAPrivateKey(encodedKey);
    }
    return null;
  }

  // Delete the private key (optional)
  Future<void> deletePrivateKey() async {
    try {
      await _storage.delete(key: 'privateKey');
      log("deleted private key first");
    } catch (e) {
      log("someting went wrong while delete the private key");
    }
  }

  String encodeRSAPublicKey(RSAPublicKey publicKey) {
    // Convert the modulus and public exponent to Uint8List
    final modulusBytes = _bigIntToUint8List(publicKey.modulus!);
    final exponentBytes = _bigIntToUint8List(publicKey.exponent!);

    // Encode the bytes as Base64 strings
    final modulusBase64 = base64.encode(modulusBytes);
    final exponentBase64 = base64.encode(exponentBytes);

    // Combine them into a single string (you can use any delimiter)
    return '$modulusBase64:$exponentBase64';
  }

  RSAPublicKey decodeRSAPublicKey(String encodedKey) {
    // Split the encoded string into modulus and exponent
    final parts = encodedKey.split(':');
    final modulusBytes = base64.decode(parts[0]);
    final exponentBytes = base64.decode(parts[1]);

    // Convert the bytes back to BigInt
    final modulus = _uint8ListToBigInt(Uint8List.fromList(modulusBytes));
    final exponent = _uint8ListToBigInt(Uint8List.fromList(exponentBytes));

    // Reconstruct the RSAPublicKey
    return RSAPublicKey(modulus, exponent);
  }

  Future<void> savePublicKeyToFirestore(
    String userId,
    RSAPublicKey publicKey,
  ) async {
    try {
      // Encode the public key
      final encodedKey = encodeRSAPublicKey(publicKey);

      // Save the encoded key to Firestore
      await FirebaseFirestore.instance.collection('users').doc(userId).update({
        'chatEncryptionPublicKey': encodedKey,
      });
      log("sucess uploding the public key");
    } catch (e) {
      log("someting went wrong while uploding the public key");
    }
  }

  Future<void> savePrivateKeyToFirestore(
    String userId,
    RSAPrivateKey privatekey,
  ) async {
    try {
      // Encode the public key
      final encodedKey = _encodeRSAPrivateKey(privatekey);

      // Save the encoded key to Firestore
      await FirebaseFirestore.instance.collection('users').doc(userId).update({
        'chatEncryptionPrivateKey': encodedKey,
      });
      log("sucess uploding the private key");
    } catch (e) {
      log("someting went wrong while uploding the private key");
    }
  }

  // Retrieve the public key from Firestore
  Future<RSAPublicKey?> getPublicKeyFromFirestore(String userId) async {
    try {
      final doc =
          await FirebaseFirestore.instance
              .collection('users')
              .doc(userId)
              .get();

      if (doc.exists &&
          doc.data()?.containsKey('chatEncryptionPublicKey') == true) {
        final encodedKey = doc.data()!['chatEncryptionPublicKey'] as String;
        return decodeRSAPublicKey(encodedKey);
      }
      return null;
    } catch (e) {
      log("someting went wrong while getting the public key from firebase");
    }
    return null;
  }

  Future<RSAPrivateKey?> getPrivateFromFirestore(String userId) async {
    try {
      final doc =
          await FirebaseFirestore.instance
              .collection('users')
              .doc(userId)
              .get();

      if (doc.exists &&
          doc.data()?.containsKey('chatEncryptionPrivateKey') == true) {
        final encodedKey = doc.data()!['chatEncryptionPrivateKey'] as String;
        return _decodeRSAPrivateKey(encodedKey);
      }
      return null;
    } catch (e) {
      log("someting went wrong while getting the public key from firebase");
    }
    return null;
  }

  Future<String> checkPrivateChatKeyFromFirebase(String userId) async {
    try {
      final doc =
          await FirebaseFirestore.instance
              .collection('users')
              .doc(userId)
              .get();

      if (doc.exists &&
          doc.data()?.containsKey('chatEncryptionPrivateKey') == true) {
        final String encodedKey =
            doc.data()!['chatEncryptionPrivateKey'] as String;
        return encodedKey;
      }
    } catch (e) {
      log("someting went wrong while checking the public key from firebase");
    }
    return "";
  }

  Future<String> deletePublicChatKeyFromFirebase(String userId) async {
    try {
      await FirebaseFirestore.instance.collection('users').doc(userId).update({
        "chatEncryptionPublicKey": "",
      });

      log("deleted key");
    } catch (e) {
      log("someting went wrong while deleting the public key from firebase");
    }
    return "";
  }
}
