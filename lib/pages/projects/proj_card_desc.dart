import 'package:flutter/material.dart';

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
        fontSize: 32,
        fontFamily: 'Inter',
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
