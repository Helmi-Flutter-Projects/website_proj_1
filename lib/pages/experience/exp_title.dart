import 'package:flutter/material.dart';
import 'package:website_proj_1/pages/custom_classes/custom_colors.dart';

class ExpTitle extends StatelessWidget {
  const ExpTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Text(
        'Experience',
        style: TextStyle(
          color: colPrimaryDark,
          fontSize: 96,
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
