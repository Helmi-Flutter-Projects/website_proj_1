import 'package:flutter/material.dart';

int currentWidth = 600;
final int mobileWidth = 950;

// Padding for sections
final desktopHPadding = 100.0;
final desktopVPadding = 20.0;
final mobileHPadding = 20.0;
final mobileVPadding = 20.0;

EdgeInsetsGeometry destopPadding = EdgeInsets.symmetric(
    horizontal: desktopHPadding, vertical: desktopVPadding);

EdgeInsetsGeometry mobilePadding =
    EdgeInsets.symmetric(horizontal: mobileHPadding, vertical: desktopVPadding);

EdgeInsetsGeometry destopContentPadding =
    EdgeInsets.symmetric(horizontal: 50, vertical: 25);

EdgeInsetsGeometry mobileContentPadding =
    EdgeInsets.symmetric(horizontal: 25, vertical: 10);

// Font sizes
final double desktopSectionHeaderFontSize = 96;
final double mobileSectionHeaderFontSize = 48;
final double desktopSubSectionHeaderFontSize = 48;
final double mobileSubSectionHeaderFontSize = 24;

final double desktopExpHeader1FontSize = 48;
final double mobileExpHeader1FontSize = 36;
final double desktopExpHeader2FontSize = 32;
final double mobileExpHeader2FontSize = 24;
final double desktopExpHeader3FontSize = 32;
final double mobileExpHeader3FontSize = 24;
final double desktopExpDescFontSize = 32;
final double mobileExpDescFontSize = 24;
