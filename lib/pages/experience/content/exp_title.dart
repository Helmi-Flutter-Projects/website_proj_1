import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/constants.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';

class ExpTitle extends StatelessWidget {
  final String title;
  const ExpTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Text(
        title,
        style: TextStyle(
          color: colSecondary,
          fontSize: (currentWidth < mobileWidth)
              ? mobileExpHeader1FontSize
              : desktopExpHeader1FontSize,
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
