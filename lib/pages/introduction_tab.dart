import 'package:flutter/material.dart';

class IntroductionTab extends StatelessWidget {
  const IntroductionTab({super.key});

  final hPadding = 20.0;
  final vPadding = 300.0;

  @override
  Widget build(BuildContext context) {
    // Having difficulty just trying to make the background
    // a solid, transparent color. Doing this workaround.
    final primaryColor = Theme.of(context).colorScheme.primary;
    final r = (primaryColor.r * 255).round();
    final g = (primaryColor.g * 255).round();
    final b = (primaryColor.b * 255).round();

    return SliverToBoxAdapter(
      child: Container(
        decoration: BoxDecoration(
          color: Color.fromARGB(100, r, g, b),
        ),
        padding: EdgeInsets.fromLTRB(hPadding, vPadding, hPadding, vPadding),
        child: Center(
          child: Column(
            children: [
              RichText(
                text: TextSpan(
                    text: "Helmi Hernandez",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                textScaler: TextScaler.linear(6.0),
              ),
              RichText(
                text: TextSpan(
                  text: "\n• Computer Science Undergrad",
                  children: <TextSpan>[
                    TextSpan(
                      text: "\n• VR/AR Developer",
                    ),
                    TextSpan(
                      text: "\n• USMC veteran",
                    )
                  ],
                ),
                softWrap: true,
                textAlign: TextAlign.left,
                textScaler: TextScaler.linear(3.0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
