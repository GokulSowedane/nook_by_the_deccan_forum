import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:googleapis_auth/auth_io.dart' as auth;

class FirebaseServiceAccessToken {
  Future<String> getAccessToken() async {
    final serviceAccountJson = {
      "client_id": "106258451492692883732",
      "type": "service_account",
      "project_id": "nook-fff96",
      "private_key_id": "ef20f99863b4a11772028c377a037c69741293bb",
      "private_key":
          "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQC5xIWfDxHgKLCQ\nile70M9LMg3CM4dXsePhVH+IfeiQ8v8+4Ot1mV4zb7gkWVCthezq+IYCN4YPdlwI\nXoyGe76aMGtCkxkYyNLrmToF2NvRkgJLy+lhYs5MamrJZ38d9X1Jt5sYDWl3l2NT\nuVKvLn4D89M6bNejinS9RlwrsOIV/3W/PUWy0HubpZgbbk/+8/4FO+ON052iySFu\nbXEsGRE0D3UeDwetnBq49qoiH/1wdYp0V9Krs1VDZFS2yHbzttZRwOk06/NU8ihk\nQW0Oy8dUMe069JUhQ9WG16+FDMgmVmYnxpZzrFkecnTmxsYEpaT6tpKSy+++OX4j\nA1R1g7QfAgMBAAECggEABcitImEtPM33hWCRT7s2IRC7Ze8FyUC0KClh2SWWbqDq\nOpJ1MlGmobJaSONxBB4V3NEFFx+UcHnObsJG3M8Qhat5Q3biAqgKDSTVriXs3i8O\nHD8KkqopYy6zCXdL+WpRztBFJ3APdxZDFPHBtcucR9I5IuoNor1mWhhNOV0GBQpE\nB+idFC3sd9wLM1nZXhvOVnnuftJBAJnrZ2YyBU1bW28Mg+qHTHK/b+wL/ZrkkQ0i\ntgSRmiLFUTBZclUNaKakp6cDaucER/Zw72ha9OVWfHX98iViyb7xuqdvVbNSbmAj\nBWu4fUAoFFj+9mIQ5H/QTTZCdOJjAKKKNmfIHAcUpQKBgQDsfuK1CDc69r5UW3Jp\n0tWNN+KuEXQP6FrZiP2dTNFynTzyr5DO5R6jK5Y6zjaTQPpJmCYIkOOigpQVZdJn\nAUvv6jvvAHH7A6r/cpZM56loNnmuLKOCc/UPAJGwmhwazonstdlU9tvjOqnfSyJx\n5kXGe38ZhFeb690bf4n5AgTHxQKBgQDJFp7RDZX42IdH1zAQFML8x4slNQSuLXyl\nMrUXXqLvGP+OSrtLKnfV8G3OqGxfdzgJc1aItvYoUFF0HKUMSHnqshV/dBe2VBKr\nAG+swur++gd8U1cqf2xTBtlJXGYHJatNpwdMyFKVURyqgxxr4pEzHboeJJ4en8uf\nzpHyBsLmkwKBgCRJs++jOxZJFhtLjNrABxSMJrQe6XgnZwlKA+BHETxM9DUoy0dz\n0Keo4HxVd/pQVhdEyVE3KjadYquF3CsB/+zoPBoIL3UcsvhPVNCoG05qTXF0WAKE\nWG3c4H4Ap59VYcR4gsiOuF69eaNRnA9uDfbOrEn2DJtYLa0yfLFApgshAoGBAMIP\nEGlTIR4raDJOWtXKE3p636+igMfOofGTA+xvqfHwQAAD4sfhThCqnG3JX/ypQuzr\n3+DEIL469MCHPEikUPPLtK9xS8jrTbC1FRC2cq5qgHrcuswKeHGPtHX1s4jGM5EW\n1halY/0xb+al7PG4jsOztn+MewO21n18jp/xInn9AoGBAM2463YrvO9k7FO9tOsy\nzXS5NEsJ9Scf6wLqcFAY6a42Z9St42yrpFNfYxsUEq+PZmQd/f7NK1X69eaiNQzT\nd/vm/gFYsjkKbP/Qnftah6/yxJ+F07f4t8PCKOEMaNHdaFt2W5sHH2d2BhyInkQe\nv51M0HYmCM6VpT4afIna6Q1z\n-----END PRIVATE KEY-----\n",
      "client_email": "pushnotification@nook-fff96.iam.gserviceaccount.com",
      "token_uri": "https://oauth2.googleapis.com/token",
    };

    List<String> scope = ['https://www.googleapis.com/auth/firebase.messaging'];

    try {
      final credentials = auth.ServiceAccountCredentials.fromJson(
        serviceAccountJson,
      );
      final client = await auth.clientViaServiceAccount(credentials, scope);

      return client.credentials.accessToken.data;
    } catch (e) {
      Fluttertoast.showToast(
        msg: "Error: $e",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
      return '';
    }
  }
}
