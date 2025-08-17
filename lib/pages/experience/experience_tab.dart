import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/cus_backgrounds.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';
import 'package:website_proj_1/pages/experience/exp_class.dart';
import 'package:website_proj_1/custom_classes/section_title.dart';
import 'package:website_proj_1/pages/experience/experience_card.dart';

class ExperienceTab extends StatefulWidget {
  const ExperienceTab({super.key});

  @override
  State<ExperienceTab> createState() => _ExperienceTabState();
}

class _ExperienceTabState extends State<ExperienceTab> {
  final hPadding = 100.0;
  final vPadding = 20.0;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Container(
        width: double.infinity,
        padding: (currentWidth < mobileWidth) ? mobilePadding : destopPadding,
        decoration: baseBackground,
        child: Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            spacing: 24,
            children: [
              SectionTitle(title: "Experience"),
              for (var i = 0; i < expList.length; i++)
                Padding(
                  // padding: contentPadding,
                  padding: (currentWidth < mobileWidth)
                      ? mobileContentPadding
                      : destopContentPadding,
                  child: ExperienceCard(myExp: expList[i]),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
