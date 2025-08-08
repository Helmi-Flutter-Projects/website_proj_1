import 'package:flutter/material.dart';

class ExpTitle extends StatelessWidget {
  const ExpTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Text(
        'Experience',
        style: TextStyle(
          fontSize: 96,
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
