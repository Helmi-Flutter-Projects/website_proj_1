import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/constants.dart';
import 'package:website_proj_1/custom_classes/section_title.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';

class Emails extends StatelessWidget {
  const Emails({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      // spacing: 10.0,
      spacing: (currentWidth < mobileWidth) ? 2 : 10,
      children: [
        SectionTitle(
          title: "Emails",
          subSection: true,
          color: const Color.fromARGB(255, 255, 232, 214),
        ),
        SelectableText(
          email_1,
          textAlign: TextAlign.left,
          textScaler: TextScaler.linear(1.0),
          style: TextStyle(
              fontSize: (currentWidth < mobileWidth) ? header6 : header5,
              color: Colors.white),
        ),
        SelectableText(
          email_2,
          textAlign: TextAlign.left,
          textScaler: TextScaler.linear(1.0),
          style: TextStyle(
              fontSize: (currentWidth < mobileWidth) ? header6 : header5,
              color: Colors.white),
        )
      ],
    );
  }
}
