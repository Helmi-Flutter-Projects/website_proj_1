import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/cus_backgrounds.dart';
import 'package:website_proj_1/custom_classes/constants.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';

class IntroductionTab extends StatelessWidget {
  const IntroductionTab({super.key});

  @override
  Widget build(BuildContext context) {
    // final currentWidth = MediaQuery.of(context).size.width;
    final double desktopFontSize = 48;
    final double mobileFontSize = 24;

    return SliverToBoxAdapter(
        child: Container(
      decoration: baseBackground,
      width: double.infinity,
      // padding: EdgeInsets.symmetric(
      //     horizontal:
      //         (currentWidth < mobileWidth) ? mobileHPadding : desktopHPadding,
      //     vertical: desktopVPadding),
      padding: (currentWidth < mobileWidth) ? mobilePadding : destopPadding,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 10,
        children: [
          // Center(child: Text(currentWidth.toString())),
          Flexible(
            child: SelectionArea(
              child: SelectableText.rich(
                scrollPhysics: ClampingScrollPhysics(),
                TextSpan(
                  children: [
                    TextSpan(
                      text:
                          'Hi! My name is Helmi. I\'m a USMC veteran, and currently attending Nova Southeastern University (NSU) as a Computer Science Major.\n\n',
                      style: TextStyle(
                        color: colPrimaryDark,
                        // fontSize: 48,
                        fontSize: (currentWidth < mobileWidth)
                            ? mobileFontSize
                            : desktopFontSize,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextSpan(
                      text: 'Expected Graduation: Dec 2027.',
                      style: TextStyle(
                        color: colPrimaryDark,
                        // fontSize: 48,
                        fontSize: (currentWidth < mobileWidth)
                            ? mobileFontSize
                            : desktopFontSize,
                        fontStyle: FontStyle.italic,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ));
  }
}
