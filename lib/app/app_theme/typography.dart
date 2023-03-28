import 'package:flutter/material.dart';


TextStyle interText() {
  return TextStyle(fontFamily: TextFontFamily.inter);
}


class TextFontFamily {
//==============================================================================
// ** Font Names **
//==============================================================================
  static const String inter = "inter";
}

extension TextStyleExtensions on TextStyle {
//==============================================================================
// ** Weights **
//==============================================================================
  TextStyle get bold => weight(FontWeight.w600);

//==============================================================================
// ** Style List **
//==============================================================================
  TextStyle get normal10w400 =>
      customStyle(
        fontSize: 10,
        letterSpacing: 0.0,
        weight: FontWeight.w400,
      );

  TextStyle get normal17w700 =>
      customStyle(
        fontSize: 17.5,
        letterSpacing: 0.0,
        weight: FontWeight.w700,
      );

  TextStyle get normal12w400 =>
      customStyle(
        fontSize: 12,
        letterSpacing: 0.0,
        weight: FontWeight.w400,
      );

  TextStyle get normal12w500 =>
      customStyle(
        fontSize: 12,
        letterSpacing: 0.0,
        weight: FontWeight.w500,
      );

  TextStyle get normal12w600 =>
      customStyle(
        fontSize: 12,
        letterSpacing: 0.0,
        weight: FontWeight.w600,
      );

  TextStyle get normal14w400 =>
      customStyle(
        fontSize: 14,
        letterSpacing: 0.0,
        weight: FontWeight.w400,
      );

  TextStyle get normal14w500 =>
      customStyle(
        fontSize: 14,
        letterSpacing: 0.0,
        weight: FontWeight.w500,
      );

  TextStyle get normal14w600 =>
      customStyle(
        fontSize: 14,
        letterSpacing: 0.0,
        weight: FontWeight.w600,
      );

  TextStyle get normal16w600 =>
      customStyle(
        fontSize: 16,
        letterSpacing: 0.4,
        weight: FontWeight.w600,
      );

  TextStyle get normal16w500 =>
      customStyle(
        fontSize: 16,
        letterSpacing: 0.4,
        weight: FontWeight.w500,
      );

  TextStyle get normal32w600 =>
      customStyle(
        fontSize: 32,
        letterSpacing: 0.4,
        weight: FontWeight.w600,
      );

  TextStyle get medium12w500 =>
      customStyle(
        fontSize: 12,
        letterSpacing: 0.0,
        weight: FontWeight.w500,
      );

  TextStyle get medium14w500 =>
      customStyle(
        fontSize: 14,
        letterSpacing: 0.0,
        weight: FontWeight.w500,
      );

  TextStyle get medium24w500 =>
      customStyle(
        fontSize: 24,
        letterSpacing: 0.0,
        weight: FontWeight.w500,
      );

  TextStyle get semiBold16w600 =>
      customStyle(
        fontSize: 16,
        letterSpacing: 0.0,
        weight: FontWeight.w600,
      );

  TextStyle get semiBold20w600 =>
      customStyle(
        fontSize: 20,
        letterSpacing: 0.0,
        weight: FontWeight.w600,
      );

  TextStyle get bold18w700 =>
      customStyle(
        fontSize: 18,
        letterSpacing: 0.0,
        weight: FontWeight.w700,
      );

  TextStyle get get20w500 =>
      customStyle(
        fontSize: 20,
        letterSpacing: 0.0,
        weight: FontWeight.w500,
      );


  TextStyle get bold24w700 =>
      customStyle(
        fontSize: 24,
        letterSpacing: 0.0,
        weight: FontWeight.w700,
      );

//==============================================================================
// ** Shortcut for color **
//==============================================================================
  TextStyle textColor(Color v) => copyWith(color: v);

//==============================================================================
// ** Shortcut for fontWeight **
//==============================================================================
  TextStyle weight(FontWeight v) => copyWith(fontWeight: v);

//==============================================================================
// ** Shortcut for fontSize **
//==============================================================================
  TextStyle size(double v) => copyWith(fontSize: v);

//==============================================================================
// ** Shortcut for letterSpacing **
//==============================================================================
  TextStyle letterSpace(double v) => copyWith(letterSpacing: v);

//==============================================================================
// ** App Custom Style **
//==============================================================================
  TextStyle customStyle({
    required double letterSpacing,
    required double fontSize,
    required FontWeight weight,
  }) =>
      copyWith(
          letterSpacing: letterSpacing,
          fontSize: fontSize,
          fontWeight: weight,
          fontFamily: TextFontFamily.inter);
}
