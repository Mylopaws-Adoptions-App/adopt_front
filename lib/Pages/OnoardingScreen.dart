import 'package:flutter/material.dart';
import 'package:mylos_adoption_app/Pages/OnboardingScreenPages/OnboardingScreen_1.dart';
import 'package:mylos_adoption_app/Pages/OnboardingScreenPages/Question_1.dart';
import 'package:mylos_adoption_app/Pages/OnboardingScreenPages/Question_2.dart';


class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController(initialPage: 0);

  @override
  Widget build(BuildContext context) {
    return PageView(
      physics: NeverScrollableScrollPhysics(),
      controller: _controller,
      children: [
        OnboardingScreenFirst(pageController: _controller),
        QuestionFirst(pageController: _controller),
        // QuestionSecond(pageController: _controller)
      ],
    );
  }
}
