import 'package:appinio_swiper/appinio_swiper.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:fluttertoast/fluttertoast.dart';

Future<bool> handleSwipe() async {
  FlutterSecureStorage storage = FlutterSecureStorage();
  String? date = await storage.read(key: "numberofSwipesDate");
  String? numberOfSwipes = await storage.read(key: "numberofSwipes");
  if (date == null || DateTime.parse(date).day != DateTime.now().day) {
    storage.write(key: "numberofSwipes", value: "0");
    storage.write(key: "numberofSwipesDate", value: DateTime.now().toString());
    return true;
  } else {
    if (int.parse(numberOfSwipes ?? "0") >= 20) {
      Fluttertoast.showToast(
        msg: '20 swipes done for the day',
        toastLength: Toast.LENGTH_LONG,
      );
      return false;
    } else {
      storage.write(
          key: "numberofSwipes",
          value: (int.parse(numberOfSwipes ?? "0") + 1).toString());
      return true;
    }
  }
}
