import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
// import 'package:mylos_adoption_app/Pages/MainScreen/MainScreen.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';
import 'package:encrypt/encrypt.dart' as enc;
import 'package:mylos_adoption_app/Pages/Questionare/PageView.dart';

class OtpPage extends StatefulWidget {
  String id;
  String mobile;
  bool type;
  OtpPage({required this.id, required this.mobile, required this.type});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  late String otp;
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
            top: MediaQuery.of(context).size.height * (229.5 / 844),
            left: (-35 / 390) * MediaQuery.of(context).size.width,
            child: Image(
              image: AssetImage("images/otp_background.png"),
              width: (459.5 / 390) * MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height * (535 / 844),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * (75 / 844),
            left: (20 / 390) * MediaQuery.of(context).size.width,
            child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.arrow_back)),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * (148 / 844),
            left: (30 / 390) * MediaQuery.of(context).size.width,
            child: Text(
              'Enter the verification code sent to your\nmobile number',
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * (216 / 844),
            left: (115 / 390) * MediaQuery.of(context).size.width,
            child: Text(
              widget.mobile,
              style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: Color(0x80000000)),
            ),
          ),
          // Positioned(
          //   top: MediaQuery.of(context).size.height * (300 / 844),
          //   left: (110 / 390) * MediaQuery.of(context).size.width,
          //   child: SizedBox(
          //     width: 100,
          //     child: TextField(
          //       style: TextStyle(
          //       color: Color(0x80000000)
          //       ),
          //       controller: otpController,
          //       keyboardType: TextInputType.number,
          //       decoration: const InputDecoration(
          //       enabledBorder: UnderlineInputBorder(
          //       borderSide: BorderSide(color: Color(0xFF000000))),
          //       hintText: 'otp',
          //       )),
          //   )
          // ),
          Positioned(
            top: MediaQuery.of(context).size.height * (275 / 844),
            left: (45 / 390) * MediaQuery.of(context).size.width,
            child: OtpTextField(
              numberOfFields: 6,
              fieldWidth: 40,
              margin: EdgeInsets.only(right: 10),
              keyboardType: TextInputType.number,
              showFieldAsBox: false,
              filled: true,
              fillColor: Colors.white,
              //runs when a code is typed in
              onCodeChanged: (String code) {
                //handle validation or checks here
              },
              //runs when every textfield is filled
              onSubmit: (String verificationCode) {
                setState(() {
                  otp = verificationCode;
                });
                verifyOTP();
              }, // end onSubmit
            ),
          ),

          Positioned(
              top: MediaQuery.of(context).size.height * (355 / 844),
              left: (164 / 390) * MediaQuery.of(context).size.width,
              child: TextButton(
                onPressed: () {
                  print(widget.id);
                  print('resend was presses');
                  verifyOTP();
                },
                child: Text(
                  'Resend',
                  style: TextStyle(
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Color(0x80000000)),
                ),
              )),
        ]));
  }

  void verifyOTP() async {
    print('yash i sinside otp');
    print(otp);
    await register();
    PhoneAuthCredential credential =
        PhoneAuthProvider.credential(verificationId: widget.id, smsCode: otp);

    try {
      await auth.signInWithCredential(credential).then((value) {
        register();
        print("You are logged in successfully");
        Fluttertoast.showToast(
            msg: "You are logged in successfully",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.CENTER,
            timeInSecForIosWeb: 1,
            backgroundColor: Colors.red,
            textColor: Colors.white,
            fontSize: 16.0);
      });
    } catch (e) {
      //TODO: FIXXXXX
    }
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (
      context,
    ) {
      return QuestionPages(
        type: widget.type,
      );
    }));
  }

  Future<void> register() async {
    final storage = new FlutterSecureStorage();
    final plainText = widget.mobile;
    final key = "mylopaws is getting a new app...";

    //Encrypt
    enc.Encrypted encrypted = encryptWithAES(key, plainText);
    String encryptedBase64 = encrypted.base64;
    print('Encrypted data in base64 encoding: $encryptedBase64');
    var request = http.MultipartRequest(
        'POST', Uri.parse('http://35.154.38.236:1337/api/registration/'));
    request.fields.addAll({
      'username': widget.mobile,
      'password1': encryptedBase64,
      'password2': encryptedBase64
    });

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      print("Registered");
      print(response.body);
      var jsonResponse = json.decode(response.body);
      if (jsonResponse != null) {
        await storage.write(key: 'token', value: jsonResponse['key']);
        jobSet();
      }
    } else {
      print(response.reasonPhrase);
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

  void jobSet() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: 'token');
    var headers = {'Authorization': 'token $token'};
    var request = http.MultipartRequest(
        'PATCH', Uri.parse('http://35.154.38.236:1337/api/profile/'));
    if (widget.type) {
      request.fields.addAll({'job': 'Rescuer'});
    } else if (!widget.type) {
      request.fields.addAll({'job': 'Owner'});
    }

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode >= 200 && response.statusCode < 300) {
      print(await response.stream.bytesToString());

      Navigator.push(context, MaterialPageRoute(builder: (
        context,
      ) {
        return QuestionPages(
          type: widget.type,
        );
      }));
    } else {
      print(response.reasonPhrase);
    }
  }
}
