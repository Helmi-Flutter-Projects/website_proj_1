import 'package:flutter/material.dart';

class IntroductionTab extends StatelessWidget {
  const IntroductionTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Hello World!"),
          Text(
              "My name is Helmi Hernandez. I'm a Computer Science major, currently attending Nova Southeastern University (NSU). Expected to graduate December 2027."),
          Text(
              "I created this web app with Flutter to showcase the projects I've made thus far."),
        ],
      ),
    );
  }
}
