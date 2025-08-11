import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/custom_colors.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final double? fontSize;
  final Color? color;
  const SectionTitle(
      {super.key,
      required this.title,
      this.fontSize = 96,
      this.color = colPrimaryDark});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SelectableText(
        title,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
