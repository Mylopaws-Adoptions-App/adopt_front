import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:encrypt/encrypt.dart' as enc;
import 'package:mylos_adoption_app/Pages/LoginPages/otp.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:mylos_adoption_app/Pages/TestScreen.dart';

FirebaseAuth auth = FirebaseAuth.instance;
void verifyNumber(String mobile,String verificationIDRecieved, bool type,BuildContext context) async {
    await auth.verifyPhoneNumber(
        phoneNumber: mobile,
        verificationCompleted: (PhoneAuthCredential credential) async {
          await auth.signInWithCredential(credential).then((value) {
            print('Logged in successfully');
          });
        },
        verificationFailed: (FirebaseAuthException exception) {
          print(exception.message);
        },
        codeSent: (String verificationId, int? resendToken) {
          verificationIDRecieved = verificationId;
          print('verify id');
          print(verificationIDRecieved);
          // setState(() {
          //   circle = false;
          // });
          Navigator.push(context, MaterialPageRoute(builder: (
            context,
          ) {
            return OtpPage(
              id: verificationIDRecieved,
              mobile: mobile,
              type: type,
            );
          }));
          // setState(() {});
        },
        codeAutoRetrievalTimeout: (String verificationID) {});
  }

  void login(String mobile,String verificationIDRecieved, bool type,BuildContext context) async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    final plainText = mobile;
    final key = "mylopaws is getting a new app...";

    //Encrypt
    enc.Encrypted encrypted = encryptWithAES(key, plainText);
    String encryptedBase64 = encrypted.base64;
    print('Encrypted data in base64 encoding: $encryptedBase64');
    var request = http.MultipartRequest(
        'POST', Uri.parse('http://43.205.5.221:1337/api/login/'));
    request.fields.addAll({
      'username': mobile,
      'password': encryptedBase64,
    });

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      print("loggedin");
      print(response.body);
      var jsonResponse = json.decode(response.body);
      if (jsonResponse != null) {
        sharedPreferences.setString("token", jsonResponse['key']);
        Navigator.push(context, MaterialPageRoute(builder: (
          context,
        ) {
          return TestScreen();
        }));
      }
    } else {
      print(response.reasonPhrase);
      verifyNumber(mobile,verificationIDRecieved,type,context);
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