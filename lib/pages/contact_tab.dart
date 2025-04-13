import 'dart:io';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactTab extends StatelessWidget {
  const ContactTab({super.key});

  @override
  Widget build(BuildContext context) {
    final Uri linkedInUri = Uri(
        scheme: 'https', host: 'linkedin.com', path: '/in/helmi-d-hernandez/');
    final Uri githubUri =
        Uri(scheme: 'https', host: 'github.com', path: '/helmidh1');
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Contact Info Here"),
          IconButton(
            icon: FaIcon(FontAwesomeIcons.linkedin),
            // icon: Icon(Icons.link),
            onPressed: () async {
              await launchUrl(linkedInUri);
            },
          ),
          IconButton(
            icon: FaIcon(FontAwesomeIcons.github),
            // icon: Icon(Icons.link),
            onPressed: () async {
              await launchUrl(githubUri);
            },
          ),
        ],
      ),
    );
  }
}
