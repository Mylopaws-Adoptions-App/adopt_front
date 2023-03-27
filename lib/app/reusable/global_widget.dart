import 'package:flutter/material.dart';


//==============================================================================
// ** Text Widget **
//==============================================================================

Widget appText(String text,
    {TextStyle? style,
    int? maxLines,
    TextAlign? textAlign,
    TextOverflow? overflow}) {
  return Text(
    text,
    textAlign: textAlign,
    overflow: overflow,
    style: style,
    maxLines: maxLines,
  );
}
