import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/cus_backgrounds.dart';
import 'package:website_proj_1/pages/contacts/emails.dart';
import 'package:website_proj_1/pages/contacts/socials.dart';
import 'package:website_proj_1/custom_classes/constants.dart';
import 'package:website_proj_1/custom_classes/section_title.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';

class ContactsTab extends StatefulWidget {
  const ContactsTab({super.key});

  @override
  State<ContactsTab> createState() => _ContactsTabState();
}

class _ContactsTabState extends State<ContactsTab> {
  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildListDelegate([
        Container(
          padding: (currentWidth < mobileWidth) ? mobilePadding : destopPadding,
          decoration: contactBackground,
          child: Column(
            spacing: 10,
            children: [
              SectionTitle(
                title: "Contact Me",
                color: colSecondaryLight,
              ),
              (currentWidth < mobileWidth)
                  ? Column(
                      spacing: 10,
                      children: [
                        Align(alignment: Alignment.centerLeft, child: Emails()),
                        Align(
                            alignment: Alignment.centerLeft, child: Socials()),
                      ],
                    )
                  : Row(children: [
                      Expanded(flex: 2, child: Emails()),
                      Expanded(
                          flex: 1,
                          child: Align(
                              alignment: Alignment.bottomRight,
                              child: Socials())),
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
