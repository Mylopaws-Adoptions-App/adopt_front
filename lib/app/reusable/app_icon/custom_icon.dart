import 'package:flutter/material.dart';
import 'package:mylos_adoption_app/app/reusable/images/default_image.dart';
import '../../app_theme/colors.dart';

//==============================================================================
// ** App IconButton **
//=============================================================================

IconButton iconButton({
  Widget? icon,
  IconData? iconData,
  double? size,
  Color? color,
  void Function()? onPressed,
}) {
  return IconButton(
    onPressed: onPressed,
    hoverColor: AppColors.trans,
    highlightColor: AppColors.trans,
    splashColor: AppColors.trans,
    icon: icon ??
        Icon(
          iconData,
          color: color ?? AppColors.black,
          size: size,
        ),
  );
}

//==============================================================================
// ** Image Button **
//==============================================================================

IconButton ImageButton({
  String? path,
  double? width,
  double? height,
  Color? color,
  required void Function() onPressed,
}) {
  return IconButton(
    onPressed: onPressed,
    hoverColor: AppColors.trans,
    highlightColor: AppColors.trans,
    splashColor: AppColors.trans,
    icon: DefaultImage(
      path,
      width: width,
      height: height,
      color: color,
    ),
  );
}
