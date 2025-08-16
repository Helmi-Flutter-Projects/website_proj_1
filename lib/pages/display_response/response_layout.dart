import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/constants.dart';
import 'package:website_proj_1/pages/display_response/mobile_view.dart';
import 'package:website_proj_1/pages/display_response/desktop_view.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';

class ResponseLayout extends StatelessWidget {
  const ResponseLayout({super.key});

  @override
  Widget build(BuildContext context) {
    currentWidth = MediaQuery.of(context).size.width.round();

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < mobileWidth) {
          return MobileView();
        } else {
          return DesktopView();
        }
      },
    );
  }
}
