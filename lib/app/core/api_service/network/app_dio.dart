import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../../constants/app_constants.dart';
import '../../../utils/utils.dart';
import 'dio_adapter_mobile.dart';

class AppDio with DioMixin implements Dio {
  AppDio._([BaseOptions? options]) {
    HttpClientAdapter client;

    client = getAdapter();

    options = BaseOptions(
      baseUrl: Constant.baseUrl,
      contentType: 'application/x-www-form-urlencoded',
      connectTimeout: Duration(milliseconds: 3000),
      sendTimeout: Duration(milliseconds: 3000),
      receiveTimeout: Duration(milliseconds: 3000),
    );

    this.options = options;

    if (kDebugMode) {
      // Local Log
      interceptors.add(LogInterceptor(responseBody: true, requestBody: true));
    }

    httpClientAdapter = client;
  }

  static Dio getInstance() => AppDio._();
}

class HttpException implements Exception {
  HttpException(this.response);

  Response<dynamic> response;
}

String handleDioError(Object? error) {
  appPrint("error is =============> ${error.toString()}");
  if (error is DioError) {
    if (error.response?.statusCode == 400) {
      return "Error in Register With statusCode ${error.response?.statusCode}";
    } else {
      return "Something went wrong!";
    }
  }
  return error.toString();
}
