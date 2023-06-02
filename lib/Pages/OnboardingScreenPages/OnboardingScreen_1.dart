import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:keyboard_dismisser/keyboard_dismisser.dart';

class OnboardingScreenFirst extends StatefulWidget {
  final PageController pageController;

  const OnboardingScreenFirst({required this.pageController});

  @override
  State<OnboardingScreenFirst> createState() => _OnboardingScreenFirstState();
}

class _OnboardingScreenFirstState extends State<OnboardingScreenFirst> {
  @override
  Widget build(BuildContext context) {
    return KeyboardDismisser(
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Color(0xFFFFFFFF),
          body: SingleChildScrollView(
            child: Container(
              width: Get.width,
              height: Get.height,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image(
                    image: AssetImage("images/OnboardingScreenFirstGraphic.png"),
                    width: (300 / 390) * MediaQuery.of(context).size.width,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: Get.height * 0.02),
                    child: Text(
                      'Mylopaws',
                      style: TextStyle(
                          color: Colors.black, fontSize: 20, fontFamily: 'Inter', fontWeight: FontWeight.w500),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: Get.width * 0.06, vertical: Get.height * 0.04),
                    child: Text(
                      'We, at Mylopaws, do everything to create strong & tightly bonded Pawfamilies. Starting from finding a loving Pawchild for you, to helping you manage your pawchild with ease and love. We will nurture your Pawfamily with care.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height * (50 / 844),
                    width: MediaQuery.of(context).size.width * (260 / 390),
                    child: ElevatedButton(
                      onPressed: () {
                        widget.pageController.nextPage(
                          duration: Duration(milliseconds: 500),
                          curve: Curves.easeIn,
                        );
                      },
                      child: Text(
                        'Next',
                        style: TextStyle(fontSize: 16, fontFamily: 'Inter', fontWeight: FontWeight.w300),
                      ),
                      style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all<Color>(Color(0xff691A47)),
                          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                              RoundedRectangleBorder(borderRadius: BorderRadius.circular(6.0)))),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
