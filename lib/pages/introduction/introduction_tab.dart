import 'package:flutter/material.dart';
import 'package:website_proj_1/pages/custom_classes/cus_backgrounds.dart';

class IntroductionTab extends StatelessWidget {
  const IntroductionTab({super.key});

  @override
  Widget build(BuildContext context) {
    // Having difficulty just trying to make the background
    // a solid, transparent color. Doing this workaround.
    // final primaryColor = Theme.of(context).colorScheme.primary;
    // final r = (primaryColor.r * 255).round();
    // final g = (primaryColor.g * 255).round();
    // final b = (primaryColor.b * 255).round();

    final hPadding = 20.0;
    final vPadding = 20.0;

    return SliverToBoxAdapter(
        child: Container(
      decoration: baseBackground,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: hPadding, vertical: vPadding),
      // padding: const EdgeInsets.symmetric(horizontal: 29, vertical: 10),
      // padding: const EdgeInsets.symmetric(horizontal: 29),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 10,
        children: [
          Flexible(
            child: SelectableText.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text:
                        'Hi! My name is Helmi. Im a USMC veteran, and currently attending Nova Southeastern University (NSU) as a Computer Science Major.\n\n',
                    style: TextStyle(
                      color: const Color(0xFF372F29),
                      fontSize: 48,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextSpan(
                    text: 'Expected Graduation: Dec 2027.',
                    style: TextStyle(
                      color: const Color(0xFF372F29),
                      fontSize: 48,
                      fontStyle: FontStyle.italic,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ));
  }
}
