import '../../main.dart';
import '../core/api_service/api_provider.dart';

class Constant {

  static String baseUrl = 'http://65.0.57.201:1337'; // dev
  // static String baseUrl = 'http://35.154.38.236:1337'; // prod
  static String websocket = 'ws://65.0.57.201:1337/ws'; //dev
  // static String websocket = 'ws://35.154.38.236:1337/ws'; // prod
  APIProvider apiCall = sl<APIProvider>();

  // static const defaultWebLink = "https://www.capetown.gov.za/";
  // static const calendarIcon = "calendar_today_outlined";
  // static const checkIcon = "check_outlined";
  // static const arrowRightIcon = "arrow_right";
  // static const sos = "SOS";
}

