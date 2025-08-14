import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/custom_colors.dart';

BoxDecoration baseBackground = BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment(0.0, -1.00),
    end: Alignment(0.0, 1.00),
    colors: [Colors.white, colPrimaryLight, Colors.white],
  ),
);

BoxDecoration contactBackground = BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment(0.0, -1.00),
    end: Alignment(0.0, 1.00),
    colors: [
      colSecondaryDark,
      colSecondaryDark
    ], // The secondond color is a lighter colSecondaryDark.
  ),
);

double expBackgroundRadius = 16.0;

ShapeDecoration expBackground = ShapeDecoration(
  gradient: LinearGradient(
    begin: Alignment(0.0, -1.00),
    end: Alignment(0.0, 1.00),
    colors: [
      colSecondaryDark,
      const Color.fromARGB(255, 85, 70, 58)
    ], // The secondond color is a lighter colSecondaryDark.
  ),
  shape: RoundedRectangleBorder(
    side: BorderSide(
      width: 8,
      strokeAlign: BorderSide.strokeAlignCenter,
      color: colSecondaryLight,
    ),
    borderRadius: BorderRadius.circular(expBackgroundRadius),
  ),
  shadows: [
    BoxShadow(
      color: Color(0x3F000000),
      blurRadius: 13,
      offset: Offset(10, 10),
      spreadRadius: 0,
    )
  ],
);
