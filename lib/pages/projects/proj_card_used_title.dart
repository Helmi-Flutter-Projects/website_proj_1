import 'package:flutter/material.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';

class ProjCardUsedTitle extends StatelessWidget {
  const ProjCardUsedTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return SelectableText(
      "Used:",
      textAlign: TextAlign.right,
      style: TextStyle(
        color: const Color.fromARGB(255, 250, 220, 197),
        fontSize: (currentWidth < mobileWidth) ? header3 : header2,
        fontFamily: 'Inter',
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
