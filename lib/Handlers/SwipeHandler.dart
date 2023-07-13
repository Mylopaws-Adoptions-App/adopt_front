import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<bool> handleSwipe() async {
  SharedPreferences storage = await SharedPreferences.getInstance();
  String? date = await storage.getString("numberofSwipesDate");
  String? numberOfSwipes = await storage.getString("numberofSwipes");
  if (date == null || DateTime.parse(date).day != DateTime.now().day) {
    storage.setString("numberofSwipes", "1");
    storage.setString("numberofSwipesDate", DateTime.now().toString());
    return true;
  } else {
    if (int.parse(numberOfSwipes ?? "0") >= 20) {
      Fluttertoast.showToast(
        msg: '20 swipes done for the day',
        toastLength: Toast.LENGTH_LONG,
      );
      return false;
    } else {
      storage.setString(
          "numberofSwipes",(int.parse(numberOfSwipes ?? "0") + 1).toString());
      return true;
    }
  }
}
