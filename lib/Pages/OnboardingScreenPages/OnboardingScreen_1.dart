import 'package:flutter/material.dart';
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
      child: Scaffold(
        backgroundColor: Color(0xFFFFFFFF),
        body: Column(
          children: [
            Stack(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height,
                  width: MediaQuery.of(context).size.width,
                ),
                Positioned(
                  top: MediaQuery.of(context).size.height * (105 / 844),
                  left: (35 / 390) * MediaQuery.of(context).size.width,
                  child: Image(
                    image:
                        AssetImage("images/OnboardingScreenFirstGraphic.png"),
                    width: (300 / 390) * MediaQuery.of(context).size.width,
                  ),
                ),
                Positioned(
                  top: MediaQuery.of(context).size.height * (432 / 844),
                  left: (1 / 2) * MediaQuery.of(context).size.width - 45,
                  child: Text(
                    'Mylopaws',
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500),
                  ),
                ),
                Positioned(
                  top: MediaQuery.of(context).size.height * (495 / 844),
                  left: (49 / 390) * MediaQuery.of(context).size.width,
                  child: Container(
                    width: MediaQuery.of(context).size.height * (150 / 390),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 38.0),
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
                    ),
                  ),
                ),
                Positioned(
                  top: MediaQuery.of(context).size.height * (701 / 844),
                  left: (65 / 390) * MediaQuery.of(context).size.width,
                  child: SizedBox(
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
                        style: TextStyle(
                            fontSize: 16,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w300),
                      ),
                      style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all<Color>(
                              Color(0xff691A47)),
                          shape:
                              MaterialStateProperty.all<RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadius.circular(6.0)))),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
