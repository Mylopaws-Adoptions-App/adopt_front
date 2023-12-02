import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:encrypt/encrypt.dart' as enc;
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/Handlers/RegisterHandler.dart';
import 'package:mylos_adoption_app/Pages/LoginPages/otp.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:mylos_adoption_app/Pages/MainScreen/MainScreen.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../Pages/OnoardingScreen.dart';
import '../Pages/Questionare/PageView.dart';
import '../app/app_theme/colors.dart';
import '../app/constants/app_constants.dart';
import '../app/utils/utils.dart';
import '../const.dart';

FirebaseAuth auth = FirebaseAuth.instance;
Global global = Get.find<Global>();

void verifyNumber(String mobile, String verificationIDRecieved, bool type,
    bool isExisting, BuildContext context) async {
  await auth.verifyPhoneNumber(
      phoneNumber: mobile,
      verificationCompleted: (PhoneAuthCredential credential) async {
        await auth.signInWithCredential(credential).then((value) {
          print('Place 1');
          login(mobile, verificationIDRecieved, type, isExisting, context);
          global.circle = false;
        });
      },
      verificationFailed: (FirebaseAuthException exception) {
        global.circle = false;
        global.update();
        print(exception.message);
        errorSnack(exception.message.toString());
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
            isExisting: isExisting,
            id: verificationIDRecieved,
            mobile: mobile,
            type: type,
          );
        }));
      },
      codeAutoRetrievalTimeout: (String verificationID) {});
}

void login(String mobile, String verificationIDRecieved, bool type,
    bool isExisting, BuildContext context) async {
  final storage = new FlutterSecureStorage();
  final plainText = mobile;
  final key = "mylopaws is getting a new app...";

  //Encrypt
  enc.Encrypted encrypted = encryptWithAES(key, plainText);
  String encryptedBase64 = encrypted.base64;
  print('Encrypted data in base64 encoding: $encryptedBase64');
  var response =
      await http.post(Uri.parse('${Constants.baseUrl}/api/login/'), body: {
    'username': mobile.substring(mobile.length - 10),
    'password': encryptedBase64,
  });
  global.circle = false;
  global.update();
  if (response.statusCode >= 200 && response.statusCode < 300) {
    await storage.write(key: 'mobile', value: mobile);
    print("Place 5");
    print(response.body);
    print(response.statusCode);
    var jsonResponse = json.decode(response.body);
    if (jsonResponse != null) {
      if (type && (jsonResponse["profile"]["job"] == "Rescuer")) {
        print(jsonResponse);
        Fluttertoast.showToast(
            msg: "You are logged in successfully",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: AppColors.purple,
            textColor: Colors.white,
            fontSize: 16.0);
        await storage.write(key: 'token', value: jsonResponse['key']);
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (
          context,
        ) {
          return TestScreen(
            type: type,
            pageIndex: 0,
          );
        }));
      } else if ((type == false) &&
          jsonResponse["profile"]["job"] == "Adopter") {
        Fluttertoast.showToast(
            msg: "You are logged in successfully",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: AppColors.purple,
            textColor: Colors.white,
            fontSize: 16.0);
        print(jsonResponse);
        await storage.write(key: 'token', value: jsonResponse['key']);
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (
          context,
        ) {
          return TestScreen(
            type: type,
            pageIndex: 0,
          );
        }));
      } else if (isExisting && jsonResponse["profile"]["job"] == "Existing") {
        Fluttertoast.showToast(
            msg: "You are logged in successfully",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: AppColors.purple,
            textColor: Colors.white,
            fontSize: 16.0);
        print(jsonResponse);
        await storage.write(key: 'token', value: jsonResponse['key']);
        await storage.write(key: 'mobile', value: mobile);
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (
          context,
        ) {
          return TestScreen(
            type: type,
            pageIndex: 0,
          );
        }));
      } else {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) {
            return OnboardingScreen();
          }),
          (route) => true,
        );
        errorSnack(
            "The number you are using is already registered as ${jsonResponse["profile"]["job"]}. Please login using the correct user type.");
      }
    }
  } else {
    print(response.reasonPhrase);
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (
      context,
    ) {
      return QuestionPages(
        mobile: mobile,
        type: type,
        isExisting: isExisting,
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
