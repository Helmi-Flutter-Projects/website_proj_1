import 'package:flutter/material.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';

class ProjCardUsedTech extends StatelessWidget {
  final String usedTech;
  const ProjCardUsedTech({super.key, required this.usedTech});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SelectableText(
          usedTech,
          style: TextStyle(
            color: const Color.fromARGB(255, 219, 219, 219),
            fontSize: (currentWidth < mobileWidth) ? header4 : header3,
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
