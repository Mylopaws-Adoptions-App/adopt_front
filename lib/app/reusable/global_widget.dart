import 'package:flutter/material.dart';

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
