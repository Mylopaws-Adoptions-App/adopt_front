/*
This is api provider
This page is used to get data from API
 */
import 'package:dio/dio.dart';
import 'package:encrypt/encrypt.dart' as enc;
import 'package:shared_preferences/shared_preferences.dart';


class ApiProvider {
  ApiProvider({Dio? dio}) : _dio = dio!;
  final Dio _dio;

  final iv = enc.IV.fromLength(8);
  final encrypter = enc.Encrypter(enc.Salsa20(enc.Key.fromLength(32)));

  Future<Options> _httpHeaders() async {
    String token = await getToken();
    if (token != null) {
      return Options(
        headers: {
          'Authorization': 'Bearer ' + token,
          'Accept': 'application/json',

        },
      );
    } else {
      return Future.value(
        Options(
          headers: {
            'Accept': 'application/json',

          },
        ),
      );
    }
  }

  late Response response;
  String connErr = 'Please check your internet connection and try again';



  Future<String> getToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');
    try {
      token = encrypter.decrypt64(token ?? "", iv: iv);
    } catch (e) {
      return Future.value(token);
    }
    return Future.value(token);
  }


}
