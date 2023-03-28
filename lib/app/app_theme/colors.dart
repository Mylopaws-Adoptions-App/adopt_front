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
  static const Color red = Colors.red;
  static const Color green = Colors.green;
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color yellow = Color(0xFFffc060);
  static const Color appThemeColor = Color(0xFF003870);
  static const Color appTransparent = Colors.transparent;
  static const Color appTabUnSelectedColor = Color(0xFF8ea5bd);
  static Color shimmerBase = Colors.grey.withOpacity(0.1);
  static const Color appWhite = Color(0xFFFFFFFF);
  static const Color appSearchField = Color(0xFFFCFCFC);
  static const Color appSearchFieldBorder = Color(0xFFE5E5E5);
  static const Color border = Color(0xFFf6f9f9);
  static const Color appBlack = Color(0xFF000000);
  static const Color appGrey = Color(0xFF707070);
  static const Color appGridColor = Color(0xFFE9E9E9);
  static const Color appRed = Color(0xFFFF0000);
  static const Color appFacebook = Color(0xFF0062E0);
  static const Color appCupertinoFontColor = Color(0xFF0A84FF);
  static const Color appPrivacy = Color(0xFF003870);
  static const Color appGoogleButtonBorder = Color(0xFFD2D2D2);
  static const Color appOnBoardingDotActiveColor = Color(0XFF8ea6bd);
  static const Color kTabBar = Color(0xff049D8A);
  static const Color homeScreenGreyColor = Color(0xff707070);
  static const Color barchartSecondColor = Color(0xff1D4CDC);
  static const Color appUnRatedStar = Color(0XFFECECEC);
  static const Color blueGrade1 = Color(0XFF0047FF);
  static const Color blueGrade2 = Color(0XFF04478FC);
  static const Color redGrade1 = Color(0XFFFF0000);
  static const Color redGrade2 = Color(0XFFFC4444);
  static const Color smokeGray = Color(0XFFD9D9D9);
  static const Color purple = Color(0XFF691A47);
  static const Color productBorder = Color(0XFFE6E6E6);
  static const Color brandName = Color(0XFF999999);
}

class DarkTheme {
  static const chipSelectedDark = Color(0xffFFFFFF);
}

class LightTheme {
  static const chipSelectedDark = Color(0xff000000);
}
