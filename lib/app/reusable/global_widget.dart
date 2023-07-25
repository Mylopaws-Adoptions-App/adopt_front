import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../app_theme/colors.dart';

//==============================================================================
// ** Text Widget **
//==============================================================================

class AppText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextOverflow? overflow;

  const AppText(this.text,
      {Key? key, this.style, this.maxLines, this.textAlign, this.overflow})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      overflow: overflow,
      style: style,
      maxLines: maxLines,
    );
    ;
  }
}



ClassicHeader refreshIndicator() {
  return ClassicHeader(

    textStyle: TextStyle(color: AppColors.purple),
    completeIcon: Icon(
      Icons.check_circle_sharp,
      color: AppColors.purple,
    ),
    refreshingIcon: SizedBox(
        height: 15,
        width: 15,
        child: CircularProgressIndicator(
          color: AppColors.purple,
          strokeWidth: 3,
        )),
  );
}

