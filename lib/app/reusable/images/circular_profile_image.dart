import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app_theme/assets.dart';
import 'default_image.dart';

//==============================================================================
// ** COCT CircularImage **
//==============================================================================

class CircularImage extends StatelessWidget {
  final String? imageUrl;
  final double? size;
  final EdgeInsets margin;

  const CircularImage(
    this.imageUrl, {
    Key? key,
    this.size,
    this.margin = EdgeInsets.zero,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
   
    return Container(
      margin: margin,
      child: ClipRRect(
          borderRadius: BorderRadius.circular(Get.height * 0.99),
          child: DefaultImage(
            imageUrl,
            width: size ?? Get.height * 0.1,
            height: size ?? Get.height * 0.1,
            placeholderAsset: AssetsString.placeHolder,
          )),
    );
  }
}
