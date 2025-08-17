import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';

class Socials extends StatefulWidget {
  const Socials({super.key});

  @override
  State<Socials> createState() => _SocialsState();
}

class _SocialsState extends State<Socials> {
  final Uri linkedInUri = Uri(
      scheme: 'https', host: 'linkedin.com', path: '/in/helmi-d-hernandez/');
  final Uri githubUri =
      Uri(scheme: 'https', host: 'github.com', path: '/helmidh1');

  final double desktopIconSize = 64.0;
  final double mobileIconSize = 24.0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: (currentWidth < mobileWidth)
          ? CrossAxisAlignment.start
          : CrossAxisAlignment.end,
      children: [
        Row(
          mainAxisAlignment: (currentWidth < mobileWidth)
              ? MainAxisAlignment.start
              : MainAxisAlignment.end,
          children: [
            SelectableText(
              "LinkedIn:",
              style: TextStyle(
                  fontSize: (currentWidth < mobileWidth) ? header5 : header3,
                  color: Colors.white),
            ),
            IconButton(
              icon: FaIcon(
                FontAwesomeIcons.linkedin,
                color: Color.fromARGB(255, 10, 102, 194),
                size: (currentWidth < mobileWidth)
                    ? mobileIconSize
                    : desktopIconSize,
              ),
              onPressed: () async {
                await launchUrl(linkedInUri);
              },
            ),
          ],
        ),
        Row(
          mainAxisAlignment: (currentWidth < mobileWidth)
              ? MainAxisAlignment.start
              : MainAxisAlignment.end,
          children: [
            SelectableText(
              "GitHub:",
              style: TextStyle(
                  fontSize: (currentWidth < mobileWidth) ? header5 : header3,
                  color: Colors.white),
            ),
            IconButton(
              icon: FaIcon(
                FontAwesomeIcons.github,
                color: Color.fromARGB(255, 129, 34, 144),
                size: (currentWidth < mobileWidth)
                    ? mobileIconSize
                    : desktopIconSize,
              ),
              onPressed: () async {
                await launchUrl(githubUri);
              },
            ),
          ],
        ),
      ],
    );
  }
}
