import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../app_theme/colors.dart';
import '../app_theme/string.dart';

//==============================================================================
// ** print **
//==============================================================================

void appPrint(dynamic str) {
  debugPrint("print value: $str");
}

//==============================================================================
// ** Snacks **
//==============================================================================

errorSnack(String error) {
  showSnackBar(AppString.error, error);
}

successSnack(String success) {
  showSnackBar(AppString.success, success);
}

warningSnack(String warning) {
  showSnackBar(AppString.warning, warning);
}

showSnackBar(String title, String message) {
  Get.snackbar(
    title,
    message,
    snackPosition: SnackPosition.BOTTOM,
    backgroundColor: AppColors.purple,
    borderRadius: 20,
    margin: EdgeInsets.all(15),
    colorText: Colors.white,
    duration: Duration(seconds: 2),
    isDismissible: true,
    dismissDirection: DismissDirection.horizontal,
    forwardAnimationCurve: Curves.easeOutBack,
  );
}

//==============================================================================
// ** App Common Divider **
//==============================================================================
Widget app_divider({
  double? height,
  double? thickness,
  double? indent,
  double? endIndent,
  Color? color,
}) {
  return Divider(
    height: height,
    thickness: thickness,
    color: color,
    indent: indent,
    endIndent: endIndent,
  );
}

//==============================================================================
// ** Empty Widget **
//==============================================================================

class Empty extends StatelessWidget {
  const Empty({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}

