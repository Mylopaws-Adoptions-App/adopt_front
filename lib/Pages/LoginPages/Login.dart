import 'package:flutter/material.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:mylos_adoption_app/Handlers/LoginHandler.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:url_launcher/url_launcher.dart';

class LoginPage extends StatefulWidget {
  final bool type;
  LoginPage({required this.type});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isChecked = false;
  var mobileController = TextEditingController();
  bool circle = false;
  FirebaseAuth auth = FirebaseAuth.instance;
  String verificationIDRecieved = '';
  Color getColor(Set<MaterialState> states) {
    const Set<MaterialState> interactiveStates = <MaterialState>{
      MaterialState.pressed,
      MaterialState.hovered,
      MaterialState.focused,
    };
    if (states.any(interactiveStates.contains)) {
      return Color(0xff691A47);
    }
    return Color(0xff691A47);
  }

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
                      'Get your \nPup/Cat \nAdopted',
                      style: TextStyle(
                          color: Color(0xcc000000),
                          fontSize:
                              (64 / 390) * MediaQuery.of(context).size.width,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700),
                    )
                  : Text(
                      'Adopt a\ncute furball',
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
                      hintText: '97XXX XXXXX',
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
                    if (isChecked) {
                      FocusManager.instance.primaryFocus?.unfocus();
                      setState(() {
                        circle = true;
                      });
                      // login('+91${mobileController.text}', verificationIDRecieved,
                      //     widget.type, context);
                      verifyNumber('+91${mobileController.text}',
                          verificationIDRecieved, widget.type, context);
                      print('insidegetotp');
                    }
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
                      backgroundColor: isChecked
                          ? MaterialStateProperty.all<Color>(Color(0xff691A47))
                          : MaterialStateProperty.all<Color>(Color(0xffCCCCCC)),
                      shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                          RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6.0)))),
                ),
              ),
            ),
            Positioned(
              top: MediaQuery.of(context).size.height * (620 / 844),
              left: (55 / 390) * MediaQuery.of(context).size.width,
              child: Row(
                children: [
                  SizedBox(
                      width: (45 / 390) * MediaQuery.of(context).size.width,
                      child: Checkbox(
                        checkColor: Colors.white,
                        fillColor: MaterialStateProperty.resolveWith(getColor),
                        value: isChecked,
                        onChanged: (bool? value) {
                          setState(() {
                            isChecked = value!;
                          });
                        },
                      )),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.6,
                    child: Text(
                      'I give consent to the Terms and conditions mentioned in Mylopaws Privacy Policy',
                      softWrap: true,
                    ),
                  )
                ],
              ),
            ),
            Positioned(
              top: MediaQuery.of(context).size.height * (690 / 844),
              left: (135 / 390) * MediaQuery.of(context).size.width,
              child: InkWell(
                onTap: () async {
                  await launchUrl(Uri.parse(
                      'https://docs.google.com/document/d/1vLGRnuLoYhUjHOf80EtnSGLiN02A-T82xc0XNpARXEQ/edit?usp=sharing'));
                },
                child: Text(
                  'Mylopaws Privacy Policy',
                  style: TextStyle(
                      fontSize: 12,
                      decoration: TextDecoration.underline,
                      color: Colors.blue),
                ),
              ),
            ),
          ])),
    );
  }
}
