import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../../constants/app_constants.dart';
import 'dio_adapter_mobile.dart';


class AppDio with DioMixin implements Dio {
  AppDio._([BaseOptions? options]) {
    HttpClientAdapter client;

      client = getAdapter();


    options = BaseOptions(
      baseUrl: Constant.baseUrl,
      contentType: 'application/x-www-form-urlencoded',
      connectTimeout: Duration(milliseconds: 3000),
      sendTimeout: Duration(milliseconds: 3000),      receiveTimeout: Duration(milliseconds: 3000),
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
