import 'dart:math';

import 'package:flutter/material.dart';
import 'package:mylos_adoption_app/Handlers/LoginHandler.dart';
import 'package:mylos_adoption_app/Pages/LoginPages/otp.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mylos_adoption_app/Pages/OnboardingScreenPages/Question_1.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:encrypt/encrypt.dart' as enc;
import 'package:mylos_adoption_app/Pages/TestScreen.dart';

class LoginPage extends StatefulWidget {
  bool type;
  LoginPage({required this.type});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  var mobileController = TextEditingController();
  bool circle = false;
  FirebaseAuth auth = FirebaseAuth.instance;
  String verificationIDRecieved = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xFFFFFFFF),
        body: Stack(children: [
          SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * (75 / 844),
            left: (20 / 390) * MediaQuery.of(context).size.width,
            child: IconButton(
                onPressed: () {
                  FocusManager.instance.primaryFocus?.unfocus();
                  Navigator.pop(context);
                },
                icon: Icon(Icons.arrow_back)),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * (161 / 844),
            left: (30 / 390) * MediaQuery.of(context).size.width,
            child: widget.type
                ? Text(
                    'Start\nRescueing',
                    style: TextStyle(
                        color: Color(0xcc000000),
                        fontSize: 64,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700),
                  )
                : Text(
                    'Start\nAdopting',
                    style: TextStyle(
                        color: Color(0xcc000000),
                        fontSize: 64,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700),
                  ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * (194 / 844),
            left: (283 / 390) * MediaQuery.of(context).size.width,
            child: Image(
              image: AssetImage("images/login_paw.png"),
              width: (43.11 / 390) * MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height * (48.38 / 844),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * (415 / 844),
            left: (38 / 390) * MediaQuery.of(context).size.width,
            child: Text(
              'Enter mobile number',
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * (440 / 844),
            left: (38 / 390) * MediaQuery.of(context).size.width,
            child: SizedBox(
              width: (283 / 390) * MediaQuery.of(context).size.width,
              child: TextField(
                  style: TextStyle(color: Color(0x80000000)),
                  controller: mobileController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFF000000))),
                    hintText: '+91 XXXXX XXXXX',
                  )),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * (546 / 844),
            left: (65 / 390) * MediaQuery.of(context).size.width,
            child: SizedBox(
              height: MediaQuery.of(context).size.height * (50 / 844),
              width: MediaQuery.of(context).size.width * (260 / 390),
              child: ElevatedButton(
                onPressed: () async {
                  FocusManager.instance.primaryFocus?.unfocus();
                  setState(() {
                    circle = true;
                  });
                  login(mobileController.text, verificationIDRecieved, widget.type, context);
                  print('insidegetotp');
                },
                child: circle
                    ? CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.0,
                      )
                    : Text(
                        'Get OTP',
                        style: TextStyle(
                            fontSize: 16,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w500),
                      ),
                style: ButtonStyle(
                    backgroundColor:
                        MaterialStateProperty.all<Color>(Color(0xff691A47)),
                    shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                        RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6.0)))),
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * (729 / 844),
            left: (85 / 390) * MediaQuery.of(context).size.width,
            child: Text(
              'mylopaws',
              style: TextStyle(
                  color: Color(0xb3CCCCCC),
                  fontSize: 48,
                  fontFamily: 'Rubik',
                  fontWeight: FontWeight.w700),
            ),
          ),
        ]));
  }

  // void verifyNumber() async {
  //   await auth.verifyPhoneNumber(
  //       phoneNumber: mobileController.text,
  //       verificationCompleted: (PhoneAuthCredential credential) async {
  //         await auth.signInWithCredential(credential).then((value) {
  //           print('Logged in successfully');
  //         });
  //       },
  //       verificationFailed: (FirebaseAuthException exception) {
  //         print(exception.message);
  //       },
  //       codeSent: (String verificationId, int? resendToken) {
  //         verificationIDRecieved = verificationId;
  //         print('verify id');
  //         print(verificationIDRecieved);
  //         setState(() {
  //           circle = false;
  //         });
  //         Navigator.push(context, MaterialPageRoute(builder: (
  //           context,
  //         ) {
  //           return OtpPage(
  //             id: verificationIDRecieved,
  //             mobile: mobileController.text,
  //             type: widget.type,
  //           );
  //         }));
  //         setState(() {});
  //       },
  //       codeAutoRetrievalTimeout: (String verificationID) {});
  // }

  // void login() async {
  //   SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  //   final plainText = mobileController.text;
  //   final key = "mylopaws is getting a new app...";

  //   //Encrypt
  //   enc.Encrypted encrypted = encryptWithAES(key, plainText);
  //   String encryptedBase64 = encrypted.base64;
  //   print('Encrypted data in base64 encoding: $encryptedBase64');
  //   var request = http.MultipartRequest(
  //       'POST', Uri.parse('http://43.205.5.221:1337/api/login/'));
  //   request.fields.addAll({
  //     'username': mobileController.text,
  //     'password': encryptedBase64,
  //   });

  //   var streamedResponse = await request.send();
  //   var response = await http.Response.fromStream(streamedResponse);

  //   if (response.statusCode >= 200 && response.statusCode < 300) {
  //     print("loggedin");
  //     print(response.body);
  //     var jsonResponse = json.decode(response.body);
  //     if (jsonResponse != null) {
  //       sharedPreferences.setString("token", jsonResponse['key']);
  //       Navigator.push(context, MaterialPageRoute(builder: (
  //         context,
  //       ) {
  //         return TestScreen();
  //       }));
  //     }
  //   } else {
  //     print(response.reasonPhrase);
  //     verifyNumber();
  //   }
  // }

  // ///Encrypts the given plainText using the key. Returns encrypted data
  // enc.Encrypted encryptWithAES(String key, String plainText) {
  //   final cipherKey = enc.Key.fromUtf8(key);
  //   final encryptService =
  //       enc.Encrypter(enc.AES(cipherKey, mode: enc.AESMode.cbc));
  //   final initVector = enc.IV.fromUtf8(key.substring(0,
  //       16)); //Here the IV is generated from key. This is for example only. Use some other text or random data as IV for better security.

  //   enc.Encrypted encryptedData =
  //       encryptService.encrypt(plainText, iv: initVector);
  //   return encryptedData;
  // }
}
