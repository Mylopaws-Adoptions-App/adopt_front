import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../const.dart';

class EditProfile extends GetxController {
  bool _isLoading = true;

  bool get isLoading => _isLoading;

  set isLoading(bool value) {
    _isLoading = value;
    update();
  }

  bool _first = true;

  bool get first => _first;

  set first(bool value) {
    _first = value;
    update();
  }

  bool _value = false;

  bool get value => _value;

  set value(bool value) {
    _value = value;
    update();
  }

  List _details = [];

  List get details => _details;

  set details(List value) {
    _details = value;
    update();
  }

  bool _isExisting = false;

  bool get isExisting => _isExisting;

  set isExisting(bool value) {
    _isExisting = value;
    update();
  }

  FlutterSecureStorage _secu = FlutterSecureStorage();

  Future<void> getDetails() async {
    final storage = new FlutterSecureStorage();
    var token = await storage.read(key: 'token');
    var headers = {'Authorization': 'token $token'};

    var request = http.MultipartRequest(
        'GET', Uri.parse('${Constants.baseUrl}/api/profile/'));

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode >= 200 && response.statusCode < 300) {
      print('got profile');
      var jsonResponse = await response.stream.bytesToString();
      var result = jsonDecode(jsonResponse);
      details.clear();
      details.add(result);
      print(details);
    } else {
      print(response.reasonPhrase);
    }
    isLoading = false;
  }

  checkIsExisting() async {
    String? typeString = await _secu.read(key: 'isExisting');

    if (typeString?.toLowerCase() == "true".toLowerCase()) {
      isExisting = true;
      update();
    } else {
      isExisting = false;
      update();
    }
  }

  @override
  Future<void> onInit() async {
    if (first) {
      await getDetails();
      checkIsExisting();
      first = false;
    }
    super.onInit();
  }
}
