import 'package:flutter/material.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';

class ExpLocation extends StatelessWidget {
  final String city;
  final String? state;
  const ExpLocation({super.key, required this.city, this.state});

  @override
  Widget build(BuildContext context) {
    return SelectableText(
      (city == "Remote") ? city : '$city, $state',
      style: TextStyle(
        color: Colors.white,
        fontSize: (currentWidth < mobileWidth) ? header5 : header4,
        fontFamily: 'Inter',
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
