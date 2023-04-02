import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class AppColors {
  const AppColors._();

  static bool isDarkTheme() {
    return Get.isDarkMode;
  }

  static changeThemeMode() {
    if (Get.isDarkMode) {
      Get.changeThemeMode(ThemeMode.light);
      // AppPref().isDark = false;
    } else {
      Get.changeThemeMode(ThemeMode.dark);
      // AppPref().isDark = true;
    }
  }

  static Color blackWhiteColor() {
    return isDarkTheme()
        ? DarkTheme.chipSelectedDark
        : LightTheme.chipSelectedDark;
  }

//==============================================================================
// ** Single Colors **
//==============================================================================

  static const Color trans = Colors.transparent;
  static const Color black = Colors.black;
  static const Color red = Colors.red;
  static const Color purple = Color(0xff691A47);
  static const Color green = Colors.green;
  static const Color yellow = Color(0xffffc060);
  static const Color white = Colors.white;
  static const Color appWhite = Color(0xffFFFFFF);
  static const Color skyGrey = Color(0xffE6E6E6);
  static const Color deepWhite = Color(0xffF2F2F2);
  static const Color smokeGray = Color(0xffD9D9D9);
  static const Color lightGrey = Color(0xff999999);
  static const Color appGrey = Color(0xff707070);
  static const Color lookGrey = Color(0xffCCCCCC);
  static const Color skyBlue = Color(0xff18A0FB);
  static const Color windGrey = Color(0xff898989);
  static const Color darkGrey = Color(0xff454545);
}

class DarkTheme {
  static const chipSelectedDark = Color(0xffFFFFFF);
}

class LightTheme {
  static const chipSelectedDark = Color(0xff000000);
}
