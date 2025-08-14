import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/custom_colors.dart';

class ProjCardTitle extends StatelessWidget {
  final String title;
  const ProjCardTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return SelectableText(
      title,
      style: TextStyle(
        color: colSecondaryLight,
        fontSize: 54,
        fontFamily: 'Inter',
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
