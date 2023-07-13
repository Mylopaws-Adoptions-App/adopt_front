import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:encrypt/encrypt.dart' as enc;
import 'package:shared_preferences/shared_preferences.dart';

import '../Pages/Questionare/PageView.dart';
import '../const.dart';
import 'FirebaseHandler.dart';

Future<void> register(String mobile, bool type, BuildContext context) async {
  SharedPreferences storage = await SharedPreferences.getInstance();
  final plainText = mobile;
  final key = "mylopaws is getting a new app...";

  //Encrypt
  enc.Encrypted encrypted = encryptWithAES(key, plainText);
  String encryptedBase64 = encrypted.base64;
  print('Encrypted data in base64 encoding: $encryptedBase64');
  var request = http.MultipartRequest(
      'POST', Uri.parse('${Constants.baseUrl}/api/registration/'));
  request.fields.addAll({
    'username': mobile,
    'password1': encryptedBase64,
    'password2': encryptedBase64
  });

  var streamedResponse = await request.send();
  var response = await http.Response.fromStream(streamedResponse);

  if (response.statusCode >= 200 && response.statusCode < 300) {
    print("Registered");
    print(response.body);
    var jsonResponse = json.decode(response.body);
    cloudDebug('register', '$jsonResponse');
    if (jsonResponse != null) {
      await storage.setString('token',jsonResponse['key']);
      print('before jobset');
      jobSet(type, context, jsonResponse['key']);
    }
  } else {
    print(response.reasonPhrase);
    cloudDebug('register failed', '${response.reasonPhrase}');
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

void jobSet(bool type, BuildContext context, String token) async {
  SharedPreferences storage = await SharedPreferences.getInstance();
  var notif = await storage.getString('notif');
  print('notif key');
  print(notif);
  var headers = {'Authorization': 'token $token'};
  var request = http.MultipartRequest(
      'PATCH', Uri.parse('${Constants.baseUrl}/api/profile/'));
  if (type) {
    request.fields.addAll({'job': 'Rescuer', 'reg_token': '$notif'});
  } else if (!type) {
    request.fields.addAll({'job': 'Owner', 'reg_token': '$notif'});
  }

  request.headers.addAll(headers);

  http.StreamedResponse response = await request.send();
  print('job sent');
  if (response.statusCode >= 200 && response.statusCode < 300) {
    var answer = await response.stream.bytesToString();
    print(answer);
    print("answer");

    // Navigator.pushReplacement(context, MaterialPageRoute(builder: (
    //   context,
    // ) {
    //   return QuestionPages(
    //     type: type,
    //   );
    // }));
  } else {
    print('failed job');
    print(response.reasonPhrase);
  }
}
