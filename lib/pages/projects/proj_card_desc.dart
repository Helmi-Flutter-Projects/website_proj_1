import 'package:flutter/material.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';

class ProjCardDesc extends StatelessWidget {
  final String description;
  const ProjCardDesc({super.key, required this.description});

  @override
  Widget build(BuildContext context) {
    return SelectableText(
      description,
      textAlign: TextAlign.left,
      style: TextStyle(
        color: Colors.white,
        fontSize: (currentWidth < mobileWidth) ? header5 : header4,
        fontFamily: 'Inter',
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
