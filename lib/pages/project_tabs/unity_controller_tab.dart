import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class UnityControllerTab extends StatelessWidget {
  const UnityControllerTab({super.key});

  @override
  Widget build(BuildContext context) {
    final Uri unityUri = Uri(
        scheme: 'https',
        host: 'play.unity.com',
        path: '/en/games/6aad59ab-da3d-49ff-a342-e0009a17262c/movproject1');

    return Row(
      children: <Widget>[
        Expanded(
          child: Container(
            decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [
              Colors.black,
              Colors.white,
            ])),
            // color: Colors.blueAccent,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Here's a game controller I worked on!"),
              ],
            ),
          ),
        ),
        Expanded(
          child: Container(
            color: Colors.amberAccent,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: FaIcon(FontAwesomeIcons.android),
                  onPressed: () async {
                    await launchUrl(unityUri);
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
