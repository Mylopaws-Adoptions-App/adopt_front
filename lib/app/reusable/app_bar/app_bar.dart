import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/reusable/app_icon/custom_icon.dart';
import 'package:mylos_adoption_app/app/reusable/global_widget.dart';
import '../../app_theme/assets.dart';
import '../../app_theme/string.dart';

enum BarType { normal }

AppBar LopawsAppBar({
  BarType? appBarType,
  void Function()? leadingTap,
  String? trailingIcon,
  Widget? trailingWidget,
  Widget? leadingWidget,
  bool? centerTitle,
  void Function()? trailingTap,
  Color? backGroundColor,
  Widget? content,
  PreferredSizeWidget? bottom,
  List<Widget>? actionWidget,
  String? titleText,
  TextStyle? titleStyle,
}) {
//==============================================================================
// ** Normal AppBar **
//==============================================================================
  AppBar normalBar() {
    return AppBar(
        leading: leadingWidget ??
            ImageButton(
                path: AssetsString.back,
                onPressed: leadingTap ??
                    () {
                      Get.back();
                    }),
        centerTitle: centerTitle ?? false,
        title: content ??
            AppText(titleText ?? AppString.appBar, style: titleStyle),
        bottom: bottom,
        backgroundColor: backGroundColor,
        actions: actionWidget);
  }

//==============================================================================
// ** Default AppBar **
//==============================================================================
  AppBar defaultBar() {
    return AppBar(
      title: AppText(AppString.undefinedAppBar),
      centerTitle: true,
    );
  }

  switch (appBarType) {
    case BarType.normal:
      return normalBar();
    default:
      return defaultBar();
  }
}
