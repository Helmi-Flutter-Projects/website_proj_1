import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/cus_backgrounds.dart';

class IntroductionTab extends StatelessWidget {
  const IntroductionTab({super.key});

  @override
  Widget build(BuildContext context) {
    final hPadding = 100.0;
    final vPadding = 20.0;

    return SliverToBoxAdapter(
        child: Container(
      decoration: baseBackground,
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: hPadding, vertical: vPadding),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 10,
        children: [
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
                        color: const Color(0xFF192221),
                        fontSize: 48,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextSpan(
                      text: 'Expected Graduation: Dec 2027.',
                      style: TextStyle(
                        color: const Color(0xFF192221),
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
          ),
        ],
      ),
    ));
  }
}
