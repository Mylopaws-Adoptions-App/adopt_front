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
  showSnackBar(AppString.error, error, backgroundColor: AppColors.red);
}

successSnack(String success) {
  showSnackBar(AppString.success, success, backgroundColor: AppColors.green);
}

warningSnack(String warning) {
  showSnackBar(AppString.warning, warning,
      backgroundColor: AppColors.yellow, textColor: AppColors.black);
}

showSnackBar(String title, String message,
    {Color? backgroundColor, Color? textColor}) {
  Get.snackbar(
    title,
    message,
    backgroundColor: backgroundColor,
    snackPosition: SnackPosition.BOTTOM,
    colorText: textColor ?? AppColors.white,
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

