import 'package:flutter/material.dart';

class BackgroundTab extends StatelessWidget {
  const BackgroundTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          RichText(
            text: TextSpan(
              text: "Served in the Marine Corps\n2015-2020.",
              children: <TextSpan>[
                TextSpan(
                    text:
                        "\n\nStudied Game Development at Miami Dade College\n2020-2022."),
                TextSpan(
                  text:
                      "\n\nAttending Nova Southeastern University (NSU).\n2025-Present\nExpected Graduation: Dec 2027",
                ),
              ],
            ),
            softWrap: true,
            textAlign: TextAlign.center,
            textScaler: TextScaler.linear(4.0),
          ),
        ],
      ),
    );
  }
}
