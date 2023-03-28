import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/reusable/app_icon/custom_icon.dart';
import 'package:mylos_adoption_app/app/reusable/global_widget.dart';
import 'package:mylos_adoption_app/app/reusable/images/default_image.dart';
import '../../app_theme/assets.dart';
import '../../app_theme/string.dart';

enum BarType { normal }

AppBar LopawsAppBar({
  BarType? appBarType,
  void Function()? leadingTap,
  String? trailingIcon,
  Widget? trailingWidget,
  Widget? leadingWidget,
  void Function()? trailingTap,
  Color? backGroundColor,
  Widget? content,
  PreferredSizeWidget? bottom,
  List<Widget>? actionWidget,
  List<String>? actionIcon,
  String? titleText,
  TextStyle? titleStyle,
}) {
//==============================================================================
// ** Normal AppBar **
//==============================================================================
  AppBar normalBar() {
    return AppBar(
        leading: ImageButton(
            path: AssetsString.back,
            onPressed: () {
              Get.back();
            }),
        title: content ??
            appText(titleText ?? AppString.appBar, style: titleStyle),
        bottom: bottom,
        backgroundColor: backGroundColor,
        actions: actionWidget ??
            List.generate(
                actionIcon?.length ?? 0,
                (index) => ImageButton(
                    path: actionIcon?[index] ?? AssetsString.search,
                    onPressed: () {})));
  }

//==============================================================================
// ** Default AppBar **
//==============================================================================
  AppBar defaultBar() {
    return AppBar(
      title: appText(AppString.undefinedAppBar),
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
