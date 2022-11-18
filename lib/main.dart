import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mylos_adoption_app/Bloc/animal_profile/animal_profile_bloc.dart';
import 'package:mylos_adoption_app/Bloc/owner_profile/owner_profile_bloc.dart';
import 'package:mylos_adoption_app/Models/animal_profile.dart';
import 'package:mylos_adoption_app/Pages/MainScreen/MainScreen.dart';
import 'package:mylos_adoption_app/Pages/MatchedPage.dart';
import 'package:mylos_adoption_app/Pages/OnoardingScreen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:mylos_adoption_app/Pages/Questionare/PageView.dart';

Future<void> main() async {
  FlutterSecureStorage _secu = FlutterSecureStorage();
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp(secu: _secu));
}

class MyApp extends StatefulWidget {
  FlutterSecureStorage secu;
  MyApp({Key? key, required this.secu}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  late bool type;
  bool check = false;
  void initState() {
    super.initState();
    tokencheck();
  }

  void tokencheck() async {
    bool check2 = await widget.secu.containsKey(key: 'token');
    setState(() {
      check = check2;
    });
    typeCHeck();
  }

  void typeCHeck() async {
    String? typeString = await widget.secu.read(key: 'type');
    if (typeString == 'true') {
      setState(() {
        type = true;
      });
    } else {
      setState(() {
        type = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    precacheImage(
        const AssetImage("images/OnboardingScreenFirstGraphic.png"), context);
    precacheImage(const AssetImage("images/login_paw.png"), context);
    precacheImage(const AssetImage("images/or.png"), context);
    precacheImage(const AssetImage("images/otp_background.png"), context);
    return MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (context) => AnimalProfileBloc()..add(LoadAnimalProfile())),
        BlocProvider(
            create: (context) => OwnerProfileBloc()..add(LoadOwnerProfile()))
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Mylos Adoption',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: check
            ? TestScreen(
                type: type,
              )
            : const OnboardingScreen(),
      ),
    );
  }
}
