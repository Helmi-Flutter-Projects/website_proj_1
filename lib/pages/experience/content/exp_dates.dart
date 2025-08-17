import 'package:flutter/material.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';

class ExpDates extends StatelessWidget {
  final String startDate;
  final String endDate;
  const ExpDates({super.key, required this.startDate, required this.endDate});

  @override
  Widget build(BuildContext context) {
    return SelectableText(
      '$startDate - $endDate',
      style: TextStyle(
        color: Colors.white,
        fontSize: (currentWidth < mobileWidth)
            ? mobileExpHeader3FontSize
            : desktopExpHeader3FontSize,
        fontFamily: 'Inter',
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
