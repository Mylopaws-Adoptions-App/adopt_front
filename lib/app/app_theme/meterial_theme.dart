import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mylos_adoption_app/app/app_theme/typography.dart';
import 'colors.dart';

//==============================================================================
// ** Custom Theme  **
//==============================================================================
final ThemeData customTheme = ThemeData(
    useMaterial3: true,
    fontFamily: TextFontFamily.inter,
    primaryColor: AppColors.white.withOpacity(0.08),
    appBarTheme: _appBarTheme(),
    bottomNavigationBarTheme: _bottomBarTheme(),
    iconTheme: _iconThem(),
    dividerTheme: _dividerTheme(),
    progressIndicatorTheme: _loaderTheme(),
    tabBarTheme: _tabTheme(),
    elevatedButtonTheme: _elevatedButtonTheme(),
    outlinedButtonTheme: _outlineButtonTheme(),
    textButtonTheme: _textButtonTheme(),
    primaryIconTheme: _iconThem());

//==============================================================================
// ** Helper Function  **
//==============================================================================

TextButtonThemeData _textButtonTheme() =>
    const TextButtonThemeData(style: ButtonStyle());

OutlinedButtonThemeData _outlineButtonTheme() {
  return OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      side: BorderSide(color: AppColors.purple),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
    ),
  );
}

ElevatedButtonThemeData _elevatedButtonTheme() {
  return ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.purple,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
    ),
  );
}

TabBarTheme _tabTheme() {
  return TabBarTheme(
    labelColor: AppColors.black,
    unselectedLabelColor: AppColors.black,
    indicator: UnderlineTabIndicator(
        borderSide: BorderSide(
          width: 2.0,
          color: AppColors.purple,
        ),
        insets: EdgeInsets.symmetric(horizontal: 5.0)),
  );
}

ProgressIndicatorThemeData _loaderTheme() =>
    const ProgressIndicatorThemeData(color: AppColors.black);

DividerThemeData _dividerTheme() => const DividerThemeData(
      color: AppColors.black,
    );

IconThemeData _iconThem() {
  return const IconThemeData(
    color: AppColors.black,
  );
}

BottomNavigationBarThemeData _bottomBarTheme() =>
    const BottomNavigationBarThemeData();

AppBarTheme _appBarTheme() {
  return AppBarTheme(
    backgroundColor: AppColors.white,
    titleTextStyle: interText().get20w500.textColor(AppColors.black),
    elevation: 0,
    centerTitle: false,
    actionsIconTheme: IconThemeData(color: AppColors.appBlack, size: 20),
    iconTheme: const IconThemeData(color: AppColors.black),
    systemOverlayStyle: const SystemUiOverlayStyle(
      statusBarColor: AppColors.white,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );
}
