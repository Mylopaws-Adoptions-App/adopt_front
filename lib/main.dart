import 'package:flutter/material.dart';
import 'package:mylos_adoption_app/Pages/OnoardingScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();

  }
  @override
  Widget build(BuildContext context) {
    precacheImage(const AssetImage("images/OnboardingScreenFirstGraphic.png"), context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mylos Adoption',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/onboarding_screens',
      routes: {
        '/onboarding_screens':(context)=> const OnboardingScreen(),
      },
    );
  }
}

