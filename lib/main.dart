import 'package:flutter/material.dart';
import 'package:mylos_adoption_app/Pages/OnoardingScreen.dart';
import 'package:firebase_core/firebase_core.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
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
    precacheImage(
        const AssetImage("images/OnboardingScreenFirstGraphic.png"), context);
    precacheImage(const AssetImage("images/login_paw.png"), context);
    precacheImage(const AssetImage("images/or.png"), context);
    precacheImage(const AssetImage("images/otp_background.png"), context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mylos Adoption',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/onboarding_screens',
      routes: {
        '/onboarding_screens': (context) => const OnboardingScreen(),
      },
    );
  }
}
