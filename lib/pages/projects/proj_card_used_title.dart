import 'package:flutter/material.dart';

class ProjCardUsedTitle extends StatelessWidget {
  const ProjCardUsedTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return SelectableText(
      "Used:",
      textAlign: TextAlign.right,
      style: TextStyle(
        color: const Color.fromARGB(255, 250, 220, 197),
        fontSize: 48,
        fontFamily: 'Inter',
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
