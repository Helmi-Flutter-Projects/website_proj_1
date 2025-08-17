import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/constants.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';

class ExpCompany extends StatelessWidget {
  final String company;
  const ExpCompany({super.key, required this.company});

  @override
  Widget build(BuildContext context) {
    return SelectableText(
      company,
      style: TextStyle(
        color: colSecondaryLight,
        fontSize: (currentWidth < mobileWidth)
            ? mobileExpHeader2FontSize
            : desktopExpHeader2FontSize,
        fontFamily: 'Inter',
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
