import 'main.dart';
import 'marketplace/api_service/api_provider.dart';

class Constants {
  static String baseUrl = 'http://65.0.57.201:1337'; // dev
  // static String baseUrl = 'http://35.154.38.236:1337'; // prod
  static String websocket = 'ws://65.0.57.201:1337/ws'; //dev
  // static String websocket = 'ws://35.154.38.236:1337/ws'; // prod
  APIProvider apiCall = sl<APIProvider>();
}
