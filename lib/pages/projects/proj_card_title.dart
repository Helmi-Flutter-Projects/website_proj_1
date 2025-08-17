import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/constants.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';

class ProjCardTitle extends StatelessWidget {
  final String title;
  const ProjCardTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return SelectableText(
      title,
      style: TextStyle(
        color: colSecondaryLight,
        fontSize: (currentWidth < mobileWidth) ? header3 : header2,
        fontFamily: 'Inter',
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
