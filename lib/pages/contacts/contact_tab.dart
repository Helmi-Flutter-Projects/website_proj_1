import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/cus_backgrounds.dart';
import 'package:website_proj_1/pages/contacts/emails.dart';
import 'package:website_proj_1/pages/contacts/header.dart';
import 'package:website_proj_1/pages/contacts/messages.dart';
import 'package:website_proj_1/pages/contacts/socials.dart';
import 'package:website_proj_1/custom_classes/custom_colors.dart';
import 'package:website_proj_1/custom_classes/section_title.dart';

class ContactsTab extends StatefulWidget {
  const ContactsTab({super.key});

  @override
  State<ContactsTab> createState() => _ContactsTabState();
}

class _ContactsTabState extends State<ContactsTab> {
  final hPadding = 100.0;
  final vPadding = 20.0;

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildListDelegate([
        Container(
          padding:
              EdgeInsets.symmetric(horizontal: hPadding, vertical: vPadding),
          decoration: contactBackground,
          child: Column(
            children: [
              SectionTitle(
                title: "Contact Me",
                color: colSecondaryLight,
              ),
              Row(children: [
                Expanded(flex: 2, child: Emails()),
                Expanded(
                    flex: 1,
                    child: Align(
                        alignment: Alignment.bottomRight, child: Socials())),
              ])
            ],
          ),
        )
      ]),
    );
  }
}

class ContactMessage extends StatelessWidget {
  const ContactMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Feel free to send me a message to one of my emails or check out my socials.",
      softWrap: true,
      textAlign: TextAlign.center,
      textScaler: TextScaler.linear(2.0),
    );
  }
}
