import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:website_proj_1/custom_classes/custom_colors.dart';

class ProjCardButton extends StatefulWidget {
  final String scheme;
  final String host;
  final String path;
  const ProjCardButton(
      {super.key,
      required this.scheme,
      required this.host,
      required this.path});

  @override
  State<ProjCardButton> createState() => _ProjCardButtonState();
}

class _ProjCardButtonState extends State<ProjCardButton> {
  late Uri buttonUri =
      Uri(scheme: widget.scheme, host: widget.host, path: widget.path);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        onPressed: () async {
          await launchUrl(buttonUri);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: colSecondary,
          foregroundColor: colSecondaryDark,
        ),
        child: Text("Go To Project"),
      ),
    );
  }
}
