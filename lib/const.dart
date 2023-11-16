import 'package:pull_to_refresh/pull_to_refresh.dart';

class Constants {
  static String baseUrl = 'http://35.154.38.236:1337'; // dev
  static String baseUrlDev =
      'https://600d-122-180-165-122.ngrok-free.app/'; // prod
  // static String websocket = 'ws://65.0.57.201:1337/ws'; //dev
  static String websocket = 'ws://35.154.38.236:1337/ws'; // prod
  static RefreshController refreshController =
      RefreshController(initialRefresh: false);
  static RefreshController editProfile =
      RefreshController(initialRefresh: false);
}
