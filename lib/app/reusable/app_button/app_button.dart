import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mylos_adoption_app/app/app_theme/typography.dart';

import '../../app_theme/colors.dart';
import '../global_widget.dart';

//==============================================================================
// ** Elevated Button **
//==============================================================================
class AppButton extends StatelessWidget {
  final String title;
  final String? iconString;
  final Function() onPressed;
  final ButtonStyle? style;
  final Color? backgroundColor;
  final Color? borderColor;
  final TextStyle? textStyle;
  final OutlinedBorder? shape;
  final EdgeInsetsGeometry? padding;
  final Widget? child;

  const AppButton(this.title,
      {Key? key,
      this.iconString,
      required this.onPressed,
      this.style,
      this.backgroundColor,
      this.textStyle,
      this.borderColor,
      this.shape,
      this.padding, this.child})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        side: BorderSide(
          width: 1.5,
          color: borderColor ?? AppColors.trans,
        ),
        backgroundColor: backgroundColor,
        shape: shape,
        padding: padding ??
            EdgeInsets.symmetric(
                horizontal: Get.width * 0.09, vertical: Get.height * 0.015),
      ),
      child:child?? AppText(title, style: textStyle ?? inter.get16.w500.white),
    );
  }
}

//==============================================================================
// ** Outlined Button **
//==============================================================================
class AppOutlinedButton extends StatelessWidget {
  final String title;
  final void Function() onPressed;
  final OutlinedBorder? shape;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;
  final String? iconString;

  const AppOutlinedButton(this.title,
      {Key? key,
      required this.onPressed,
      this.shape,
      this.textStyle,
      this.padding,
      this.iconString})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
          vertical: Get.height * 0.01, horizontal: Get.width * 0.02),
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: AppColors.purple),
          shape: shape,
          padding: padding ??
              EdgeInsets.symmetric(
                  horizontal: Get.width * 0.09, vertical: Get.height * 0.015),
        ),
        child: AppText(title, style: textStyle ?? inter.get16.w500.purple),
      ),
    );
  }
}

//==============================================================================
// ** Text Button **
//==============================================================================
class AppTextButton extends StatelessWidget {
  final String title;
  final void Function() onPressed;
  final TextStyle? textStyle;

  const AppTextButton(this.title,
      {Key? key, required this.onPressed, this.textStyle})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: AppText(title, style: textStyle ?? inter.get13.w700.purple),
    );
  }
}
