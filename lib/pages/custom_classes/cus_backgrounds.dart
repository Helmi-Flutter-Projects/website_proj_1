import 'package:flutter/material.dart';

BoxDecoration baseBackground = BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment(0.0, -1.00),
    end: Alignment(0.0, 1.00),
    colors: [Colors.white, const Color(0xFFAAF4EE), Colors.white],
  ),
);

ShapeDecoration expBackground = ShapeDecoration(
  gradient: LinearGradient(
    begin: Alignment(0.0, -1.00),
    end: Alignment(0.0, 1.00),
    colors: [const Color(0xFF372F29), const Color.fromARGB(255, 85, 70, 58)],
  ),
  shape: RoundedRectangleBorder(
    side: BorderSide(
      width: 8,
      strokeAlign: BorderSide.strokeAlignCenter,
      color: const Color(0xFFFFB87F),
    ),
    borderRadius: BorderRadius.circular(31),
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
