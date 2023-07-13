import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:encrypt/encrypt.dart' as enc;
import 'package:mylos_adoption_app/Handlers/RegisterHandler.dart';
import 'package:mylos_adoption_app/Pages/LoginPages/otp.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:mylos_adoption_app/Pages/MainScreen/MainScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Pages/Questionare/PageView.dart';
import '../const.dart';

FirebaseAuth auth = FirebaseAuth.instance;
void verifyNumber(String mobile, String verificationIDRecieved, bool type,
    BuildContext context) async {
  await auth.verifyPhoneNumber(
      phoneNumber: mobile,
      verificationCompleted: (PhoneAuthCredential credential) async {
        // await auth.signInWithCredential(credential).then((value) {
        //   print('Place 1');
        //   login(mobile, verificationIDRecieved, type, context);
        // });
      },
      verificationFailed: (FirebaseAuthException exception) {
        print(exception.message);
        print('Place 2');
      },
      codeSent: (String verificationId, int? resendToken) {
        verificationIDRecieved = verificationId;
        print('Place 3');
        print(verificationIDRecieved);
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (
          context,
        ) {
          return OtpPage(
            id: verificationIDRecieved,
            mobile: mobile,
            type: type,
          );
        }));
      },
      codeAutoRetrievalTimeout: (String verificationID) {});
}

void login(String mobile, String verificationIDRecieved, bool type,
    BuildContext context) async {
  SharedPreferences storage = await SharedPreferences.getInstance();
  final plainText = mobile;
  final key = "mylopaws is getting a new app...";

  //Encrypt
  enc.Encrypted encrypted = encryptWithAES(key, plainText);
  String encryptedBase64 = encrypted.base64;
  print('Encrypted data in base64 encoding: $encryptedBase64');
  var request = http.MultipartRequest(
      'POST', Uri.parse('${Constants.baseUrl}/api/login/'));
  request.fields.addAll({
    'username': mobile,
    'password': encryptedBase64,
  });

  var streamedResponse = await request.send();
  var response = await http.Response.fromStream(streamedResponse);

  if (response.statusCode >= 200 && response.statusCode < 300) {
    print("Place 5");
    print(response.body);
    print(response.statusCode);
    var jsonResponse = json.decode(response.body);
    if (jsonResponse != null) {
      await storage.setString('token',jsonResponse['key']);
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (
        context,
      ) {
        return TestScreen(
          type: type,
          pageIndex: 0,
        );
      }));
    }
  } else {
    print(response.reasonPhrase);
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (
      context,
    ) {
      return QuestionPages(
        mobile: mobile,
        type: type,
      );
    }));
    // register(mobile, type, context);
  }
}

///Encrypts the given plainText using the key. Returns encrypted data
enc.Encrypted encryptWithAES(String key, String plainText) {
  final cipherKey = enc.Key.fromUtf8(key);
  final encryptService =
      enc.Encrypter(enc.AES(cipherKey, mode: enc.AESMode.cbc));
  final initVector = enc.IV.fromUtf8(key.substring(0,
      16)); //Here the IV is generated from key. This is for example only. Use some other text or random data as IV for better security.

  enc.Encrypted encryptedData =
      encryptService.encrypt(plainText, iv: initVector);
  return encryptedData;
}
