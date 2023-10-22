import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';
import 'package:mylos_adoption_app/Handlers/LoginHandler.dart';
import 'package:mylos_adoption_app/app/app_theme/colors.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/app_theme/typography.dart';
import '../../app/constants/app_constants.dart';

class LoginPage extends StatefulWidget {
  final bool type;
  final bool isExisting;

  LoginPage({required this.type, required this.isExisting});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isChecked = false;
  var mobileController = TextEditingController();
  Global global = Get.put(Global());
  bool close = false;
  FirebaseAuth auth = FirebaseAuth.instance;
  String verificationIDRecieved = '';

  Color getColor(Set<MaterialState> states) {
    const Set<MaterialState> interactiveStates = <MaterialState>{
      MaterialState.pressed,
      MaterialState.hovered,
      MaterialState.focused,
    };
    if (states.any(interactiveStates.contains)) {
      return AppColors.appWhite;
    }
    return Color(0xff691A47);
  }

  @override
  Widget build(BuildContext context) {
    return KeyboardDismisser(
      child: SafeArea(
        child: Scaffold(
            backgroundColor: Color(0xFFFFFFFF),
            appBar: AppBar(
              leadingWidth: 80,
              leading: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: IconButton(
                    onPressed: () {
                      FocusManager.instance.primaryFocus?.unfocus();
                      Navigator.pop(context);
                    },
                    icon: SvgPicture.string(SvgString.back)),
              ),
            ),
            body: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 25),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                            top: Get.height * 0.06, bottom: Get.height * 0.06),
                        child: Column(
                          children: [
                            Align(
                              alignment: Alignment.centerRight,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Image(
                                  image: AssetImage("images/login_paw.png"),
                                  width: Get.width * 0.13,
                                ),
                              ),
                            ),
                            widget.isExisting
                                ? Text(
                                    'Shop for \na cute furball',
                                    style: inter.get38.w700.black,
                                  )
                                : widget.type
                                    ? Text(
                                        'Get your \nPup/Cat Adopted',
                                        style: inter.get38.w700.black,
                                      )
                                    : Text(
                                        'Adopt a\ncute furball',
                                        style: inter.get48.w700.black,
                                      ),
                          ],
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: EdgeInsets.only(
                            top: Get.height * 0.02,
                            right: Get.width * 0.06,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Enter mobile number',
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 16,
                                        fontFamily: 'Inter',
                                        fontWeight: FontWeight.w400),
                                  ),
                                  if (close)
                                    InkWell(
                                        onTap: () {
                                          mobileController.clear();
                                          FocusManager.instance.primaryFocus
                                              ?.unfocus();
                                          setState(() {
                                            close = false;
                                          });
                                        },
                                        child: Icon(Icons.close))
                                ],
                              ),
                              TextField(
                                  style: inter.get20.black.w600,
                                  controller: mobileController,
                                  keyboardType: TextInputType.phone,
                                  cursorColor: AppColors.purple,
                                  maxLength: 10,
                                  onChanged: (value) {
                                    if (value.isNotEmpty) {
                                      setState(() {
                                        close = true;
                                      });
                                    } else {
                                      setState(() {
                                        close = false;
                                      });
                                    }
                                  },
                                  decoration: InputDecoration(
                                    counterText: "",
                                    hintStyle: inter.get16.w600
                                        .textColor(AppColors.appGrey),
                                    focusedBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: AppColors.purple, width: 2)),
                                    enabledBorder: UnderlineInputBorder(
                                        borderSide: BorderSide(
                                            color: Color(0xFF000000))),
                                    hintText: '97XXX XXXXX',
                                  )),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: Get.height * 0.02,
                        ),
                        child: Row(
                          children: [
                            Checkbox(
                              checkColor: AppColors.white,
                              fillColor:
                                  MaterialStateProperty.resolveWith((states) {
                                const Set<MaterialState> interactiveStates =
                                    <MaterialState>{
                                  MaterialState.pressed,
                                  MaterialState.hovered,
                                  MaterialState.focused,
                                };
                                if (states.any(interactiveStates.contains)) {
                                  return AppColors.appWhite;
                                }
                                return isChecked
                                    ? AppColors.purple
                                    : AppColors.appWhite;
                              }),
                              value: isChecked,
                              onChanged: (bool? value) {
                                setState(() {
                                  isChecked = value!;
                                });
                              },
                            ),
                            Expanded(
                              child: RichText(
                                text: TextSpan(
                                  text:
                                      'I give consent to the Terms and conditions mentioned in ',
                                  style: inter.get12.black.textHeight(1.5),
                                  children: [
                                    TextSpan(
                                      text: 'Mylopaws Privacy Policy',
                                      style: inter.get12
                                          .textColor(Colors.blue)
                                          .textDecoration(
                                              TextDecoration.underline),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () async {
                                          await launchUrl(Uri.parse(
                                              'https://docs.google.com/document/d/1vLGRnuLoYhUjHOf80EtnSGLiN02A-T82xc0XNpARXEQ/edit?usp=sharing'));
                                        },
                                    ),
                                    TextSpan(
                                      text:
                                          '\nCT&C, CANCELLATION & REFUND POLICY',
                                      style: inter.get12
                                          .textColor(Colors.blue)
                                          .textDecoration(
                                              TextDecoration.underline),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () async {
                                          await launchUrl(Uri.parse(
                                              'https://mylopaws.com/ctc-cancellation-refund-policy/'));
                                        },
                                    ),
                                    TextSpan(
                                      text: '\nTERMS AND CONDITION',
                                      style: inter.get12
                                          .textColor(Colors.blue)
                                          .textDecoration(
                                              TextDecoration.underline),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () async {
                                          await launchUrl(Uri.parse(
                                              'https://mylopaws.com/privacy-policy-2/'));
                                        },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      GetBuilder(
                        builder: (Global global) {
                          return Padding(
                            padding:
                                EdgeInsets.symmetric(vertical: Get.height * 0.06),
                            child: SizedBox(
                              height:
                                  MediaQuery.of(context).size.height * (50 / 844),
                              width:
                                  MediaQuery.of(context).size.width * (260 / 390),
                              child: ElevatedButton(
                                onPressed: () async {
                                  if (isChecked) {
                                    FocusManager.instance.primaryFocus?.unfocus();

                                    global.circle = true;
                                    global.update();

                                    verifyNumber(
                                        '+91${mobileController.text}',
                                        verificationIDRecieved,
                                        widget.type,
                                        widget.isExisting,
                                        context);
                                    print('insidegetotp');
                                  }
                                },
                                child: global.circle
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
                                        ? MaterialStateProperty.all<Color>(
                                            Color(0xff691A47))
                                        : MaterialStateProperty.all<Color>(
                                            Color(0xffCCCCCC)),
                                    shape: MaterialStateProperty.all<
                                            RoundedRectangleBorder>(
                                        RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(6.0)))),
                              ),
                            ),
                          );
                        }
                      ),
                    ]),
              ),
            )),
      ),
    );
  }
}
