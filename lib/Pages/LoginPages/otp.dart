import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';

// import 'package:mylos_adoption_app/Pages/MainScreen/MainScreen.dart';
import 'package:mylos_adoption_app/Handlers/LoginHandler.dart';
import 'package:mylos_adoption_app/app/app_theme/colors.dart';

import '../../app/constants/app_constants.dart';

class OtpPage extends StatefulWidget {
  String id;
  String mobile;
  bool type;
  bool isExisting;

  OtpPage(
      {required this.id,
      required this.mobile,
      required this.type,
      required this.isExisting});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  late String otp;
  FirebaseAuth auth = FirebaseAuth.instance;
  String verificationIDRecieved = '';
  Global global = Get.find<Global>();

  @override
  Widget build(BuildContext context) {
    return KeyboardDismisser(
      child: Scaffold(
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
                  icon: SvgPicture.string(SvgString.back)),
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
                    verifyNumber(widget.mobile, '', widget.type,
                        widget.isExisting, context);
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
          ])),
    );
  }

  void verifyOTP() async {
    // if(auth.authStateChanges())
    print('here in auth');
    print(auth.authStateChanges());
    PhoneAuthCredential credential =
        PhoneAuthProvider.credential(verificationId: widget.id, smsCode: otp);

    try {
      await auth.signInWithCredential(credential).then((value) async {
        login(widget.mobile, verificationIDRecieved, widget.type,
            widget.isExisting, context);
        print("Place 4");
      });
    } catch (e) {
      print('error');
      print(e);
      global.circle = false;
      global.update();
      Fluttertoast.showToast(
          msg: e.toString(),
          toastLength: Toast.LENGTH_SHORT,
          gravity: ToastGravity.CENTER,
          timeInSecForIosWeb: 1,
          backgroundColor: AppColors.purple,
          textColor: Colors.white,
          fontSize: 16.0);
    }
  }
}
