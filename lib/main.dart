import 'package:connectivity_wrapper/connectivity_wrapper.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:mylos_adoption_app/Bloc/animal_profile/animal_profile_bloc.dart';
import 'package:mylos_adoption_app/Bloc/owner_profile/owner_profile_bloc.dart';
import 'package:mylos_adoption_app/Pages/MainScreen/MainScreen.dart';
import 'package:mylos_adoption_app/Pages/OnoardingScreen.dart';

import 'app/app_theme/meterial_theme.dart';
import 'app/reusable/connectinWrapper/wrapper.dart';
import 'app/routes/app_pages.dart';
import 'app/utils/initial_bindings.dart';
import 'app/utils/remote_config.dart';
import 'const.dart';
import 'firebase_options.dart';

GetIt sl = GetIt.instance;

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print("Handling a background message: ${message.messageId}");
}

Future<void> main() async {
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
    statusBarColor: Colors.white,
    statusBarIconBrightness: Brightness.dark, // For Android (dark icons)
    statusBarBrightness: Brightness.light, // For iOS (dark icons)
  ));
  FlutterSecureStorage _secu = FlutterSecureStorage();

  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await FirebaseRemoteConfigService().initialize();
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  runApp(MyApp(secu: _secu));

  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // title
    importance: Importance.max,
  );

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(channel);

  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    RemoteNotification notification = message.notification!;
    AndroidNotification android = message.notification!.android!;
    if (notification != null && android != null) {
      print('notification!!!!');
      print(notification);
      flutterLocalNotificationsPlugin.show(
          notification.hashCode,
          notification.title,
          notification.body,
          NotificationDetails(
            android: AndroidNotificationDetails(
              channel.id,
              channel.name,
              icon: android.smallIcon,
              // other properties...
            ),
          ));
    }
  });
  NotificationSettings settings = await messaging.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );

  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    print('User granted permission');
  } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
    print('User granted provisional permission');
  } else {
    print('User declined or has not accepted permission');
  }
}

class MyApp extends StatefulWidget {
  FlutterSecureStorage secu;

  MyApp({Key? key, required this.secu}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
}

class _MyAppState extends State<MyApp> {
  // late String _token;

  Future<void> saveTokenToDatabase(String token) async {
    // Assume user is logged in for this example
    await widget.secu
      ..write(key: 'notif', value: token);
    print('message token!!!');
    print(token);
  }

  Future<void> setupToken() async {
    // Get the token each time the application loads
    String? token = await FirebaseMessaging.instance.getToken();

    // Save the initial token to the database
    await saveTokenToDatabase(token!);

    // Any time the token refreshes, store this in the database too.
    FirebaseMessaging.instance.onTokenRefresh.listen(saveTokenToDatabase);
  }

  Future<void> setupInteractedMessage() async {
    // Get any messages which caused the application to open from
    // a terminated state.
    RemoteMessage? initialMessage =
        await FirebaseMessaging.instance.getInitialMessage();

    // If the message also contains a data property with a "type" of "chat",
    // navigate to a chat screen
    if (initialMessage != null) {
      _handleMessage(initialMessage);
    }

    // Also handle any interaction when the app is in the background via a
    // Stream listener
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessage);
  }

  void _handleMessage(RemoteMessage message) {
    print('message data');
    print(message.data);
  }

  @override
  bool? type;
  bool? isExisting;
  bool check = false;

  void initState() {
    super.initState();
    tokencheck();
    setupInteractedMessage();
    setupToken();
  }

  void notifSet(String token) async {
    var notif = await widget.secu.read(key: 'notif');
    print('notif key');
    print(notif);
    var headers = {'Authorization': 'token $token'};
    var request = http.MultipartRequest(
        'PATCH', Uri.parse('${Constants.baseUrl}/api/profile/'));
    request.fields.addAll({'reg_token': '$notif'});

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();
    if (response.statusCode >= 200 && response.statusCode < 300) {
      var answer = await response.stream.bytesToString();
      print(answer);
      print("answer");
    } else {
      print('failed notif');
      print(response.reasonPhrase);
    }
  }

  void tokencheck() async {
    bool check2 = await widget.secu.containsKey(key: 'token');
    setState(() {
      check = check2;
    });
    if (check2) {
      var token = await widget.secu.read(key: 'token');
      notifSet('$token');
    }
    typeCHeck();
    isExisingCHeck();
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

  void isExisingCHeck() async {
    String? typeString = await widget.secu.read(key: 'isExisting');
    if (typeString == 'true') {
      setState(() {
        isExisting = true;
      });
    } else {
      setState(() {
        isExisting = false;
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
      child: ConnectivityAppWrapper(
        app: GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Mylopaws',
          navigatorKey: widget.navigatorKey,
          theme: customTheme,
          initialBinding: InitialBinding(),
          getPages: AppPages.routes,
          builder: (buildContext, widget) {
            return connectionWrapper(
              widget: widget,
            );
          },
          home: check
              ? TestScreen(
                  type: type!,
                  pageIndex: 0,
                )
              : const OnboardingScreen(),
        ),
      ),
    );
  }
}
