import 'package:flutter/material.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';

class ExpDescription extends StatelessWidget {
  final String description;
  const ExpDescription({super.key, required this.description});

  @override
  Widget build(BuildContext context) {
    return SelectableText(
      description,
      style: TextStyle(
        color: Colors.white,
        fontSize: (currentWidth < mobileWidth)
            ? mobileExpDescFontSize
            : desktopExpDescFontSize,
        fontFamily: 'Inter',
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
