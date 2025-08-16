import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/constants.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final bool? subSection;
  final Color? color;
  const SectionTitle(
      {super.key,
      required this.title,
      this.subSection = false,
      this.color = colPrimaryDark});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: SelectableText(
        title,
        style: TextStyle(
          color: color,
          fontSize: (subSection == false)
              ? (currentWidth < mobileWidth)
                  ? mobileSectionHeaderFontSize
                  : desktopSectionHeaderFontSize
              : (currentWidth < mobileWidth)
                  ? mobileSubSectionHeaderFontSize
                  : desktopSubSectionHeaderFontSize,
          fontFamily: 'Inter',
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
