import 'package:flutter/material.dart';

class IntroductionTab extends StatelessWidget {
  const IntroductionTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              image: NetworkImage('https://picsum.photos/1920/1080'),
              opacity: 0.5,
              fit: BoxFit.fill)),
      padding: EdgeInsets.all(20),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RichText(
              text: TextSpan(
                text: "Howdy! 🤠",
                children: <TextSpan>[
                  TextSpan(text: "\nMy name is "),
                  TextSpan(
                      text: "Helmi.",
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  TextSpan(
                    text: " (Pronounced \'",
                  ),
                  TextSpan(
                      text: "hell - me",
                      style: TextStyle(fontStyle: FontStyle.italic)),
                  TextSpan(
                    text:
                        "\'). I'm a USMC veteran, currently attending Nova Southeastern University (NSU) as a Computer Science Major. Expected to graduate December 2027.",
                  )
                ],
              ),
              softWrap: true,
              textAlign: TextAlign.center,
              textScaler: TextScaler.linear(4.0),
            ),
          ],
        ),
      ),
    );
  }
}
