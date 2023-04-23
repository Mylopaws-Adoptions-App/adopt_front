import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../../../constants/app_constants.dart';
import '../../../utils/utils.dart';
import 'dialog.dart';
import 'dio_adapter_mobile.dart';
import 'package:get/get.dart' hide Response;
import 'package:flutter/foundation.dart' as foundation;
import 'package:encrypt/encrypt.dart' as enc;

enum callMethod {
  post,
  patch,
  get,
  put,
  delete,
}

bool isInternetAvailable = false;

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
      interceptors.add(LogInterceptor(
          responseBody: true,
          requestBody: true,
          request: true,
          requestHeader: true));
    }

    httpClientAdapter = client;
  }

  static Dio getInstance() => AppDio._();
}

class ApiService {
  static Future makeApiCall(String endPoint, dynamic method,
      {Object? params, bool doShowLoader = true}) async {
    late Dio dio;
    Response? response;

    //SET BASE URL
    dio = Dio(
      BaseOptions(
        connectTimeout: Duration(milliseconds: 60000),
        receiveTimeout: Duration(milliseconds: 60000),
        baseUrl: "https://devstotech.com/php_kids_in_the_game/api/",
      ),
    );
    final iv = enc.IV.fromLength(8);
    final encrypter = enc.Encrypter(enc.Salsa20(enc.Key.fromLength(32)));

    Future<String> getToken() async {
      final storage = new FlutterSecureStorage();
      var token = await storage.read(key: 'token');
      try {
        token = encrypter.decrypt64(token ?? "", iv: iv);
      } catch (e) {
        return Future.value(token);
      }
      return Future.value(token);
    }

    //SET TOKEN
    dio.interceptors.add(InterceptorsWrapper(onRequest:
        (RequestOptions option, RequestInterceptorHandler handler) async {
      String token = await getToken();
      var customHeaders;
      if (token != null) {
        customHeaders = {
          'Authorization': 'Token 01e95ffa992a114e564c8021c4530b499480e263',
          'Accept': 'application/json',
        };
      } else {
        customHeaders = {
          'Accept': 'application/json',
        };
      }

      option.headers.addAll(customHeaders);
      handler.next(option);
    }));

    /// PreDioLogger to print api log in DEBUG mode
    if (!foundation.kReleaseMode) {
      var logger = PrettyDioLogger(
        maxWidth: 232,
        requestHeader: true,
        requestBody: true,
      );
      dio.interceptors.add(logger);
    }

    // CHECK INTERNET AVAILABLE OR NOT
    if (!isInternetAvailable) {
      errorSnack('Internet not available');
      throw "Internet not available";
    }

    if (doShowLoader) showLoader(isCancelable: false);
    try {
      if (method == callMethod.post) {
        response = await dio.post(endPoint, data: params);
      } else if (method == callMethod.get) {
        response = await dio.get(endPoint);
      } else if (method == callMethod.put) {
        response = await dio.put(endPoint, data: params);
      } else if (method == callMethod.delete) {
        response = await dio.delete(endPoint);
      }
      if (doShowLoader) dismissLoader();
      return response?.data ?? "";
    } on DioError catch (dioError) {
      if (doShowLoader) dismissLoader();
      debugPrint("callApi :: DioError -> $dioError");
      onResponseError(dioError);
      rethrow;
    } catch (error) {
      if (doShowLoader) dismissLoader();
      debugPrint("callApi :: Error -> $error");
      rethrow;
    }
  }

  static onResponseError(onError) {
    debugPrint(
        "onResponseError:onError ${onError.toString()} || ${onError.response.statusCode}");
    if (onError is DioError) {
      switch (onError.response?.statusCode) {
        case 400:

        case 401:
          // AppPref().clear();
          // AppPref().isLogin = false;
          // AppPref().token = "";
          // // showAppToast('Login expires. Please re-login with Phone number.');
          // Get.offAndToNamed(AppRouter.loginScreen);
          break;
        case 403:
        case 404:
          break;
        case 406:
          var json = onError.response?.data;
          ApiService.showErrorSheet(json['message']);
          break;
        case 408:
        case 409:
        case 422:
        case 423:
        case 426:
          break;
        case 500:
          showErrorSheet('Internal Server Error');
          break;
        default:
          break;
      }
    }
  }

  /// to show error
  static void showErrorSheet(String errorText, {Function()? onTap}) {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24), topRight: Radius.circular(24))),
      context: Get.context!,
      isScrollControlled: true,
      builder: (context) => Container(
        padding: const EdgeInsetsDirectional.only(
            start: 24, end: 24, top: 18, bottom: 18),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Error".tr,
              style: TextStyle(
                color: context.textTheme.titleLarge?.color,
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),
            const SizedBox(
              height: 18,
            ),
            for (var data in errorText.split(',')) ...{
              Container(
                margin: const EdgeInsets.only(bottom: 4),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsetsDirectional.only(top: 4),
                      child: CircleAvatar(
                          backgroundColor: context.textTheme.titleLarge?.color,
                          radius: 5),
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    Expanded(
                      child: Text(
                        data.trim().capitalizeFirst ?? "",
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          color: context.textTheme.titleLarge?.color,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            },
            const SizedBox(
              height: 16,
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: ElevatedButton(
                onPressed: onTap ?? () => Get.back(),
                child: Text("Okay"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
