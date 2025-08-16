import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/constants.dart';

class Emails extends StatelessWidget {
  const Emails({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10.0,
      children: [
        SelectableText(
          "Emails:",
          textAlign: TextAlign.center,
          textScaler: TextScaler.linear(1.0),
          style: TextStyle(
              fontSize: 64, color: const Color.fromARGB(255, 255, 232, 214)),
        ),
        SelectableText(
          email_1,
          textAlign: TextAlign.left,
          textScaler: TextScaler.linear(1.0),
          style: TextStyle(fontSize: 24, color: Colors.white),
        ),
        SelectableText(
          email_2,
          textAlign: TextAlign.left,
          textScaler: TextScaler.linear(1.0),
          style: TextStyle(fontSize: 24, color: Colors.white),
        )
      ],
    );
  }
}
