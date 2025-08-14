import 'package:flutter/material.dart';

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
            fontSize: 36,
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
