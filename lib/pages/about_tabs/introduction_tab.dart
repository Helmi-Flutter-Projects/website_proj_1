import 'package:flutter/material.dart';

class IntroductionTab extends StatelessWidget {
  const IntroductionTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
              "I created this web app with Flutter to showcase the projects I've made thus far."),
          RichText(
            text: TextSpan(
              text:
                  "My name is Helmi. I'm a Computer Science major, currently attending Nova Southeastern University (NSU). Expected to graduate December 2027.",
            ),
            softWrap: true,
          ),
        ],
      ),
    );
  }
}
