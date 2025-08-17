import 'package:flutter/material.dart';
import 'package:sliver_tools/sliver_tools.dart';
import 'package:website_proj_1/custom_classes/cus_backgrounds.dart';
import 'package:website_proj_1/custom_classes/section_title.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';
import 'package:website_proj_1/pages/skills/skills_class.dart';
import 'package:website_proj_1/pages/skills/skills_grid.dart';

class SkillsTab extends StatefulWidget {
  const SkillsTab({super.key});

  @override
  State<SkillsTab> createState() => _SkillsTabState();
}

class _SkillsTabState extends State<SkillsTab> {
  final double subSectionPadding = 24.0;

  @override
  Widget build(BuildContext context) {
    return DecoratedSliver(
        decoration: baseBackground,
        sliver: SliverPadding(
          padding: (currentWidth < mobileWidth) ? mobilePadding : destopPadding,
          sliver: MultiSliver(children: [
            SectionTitle(title: "Skills"),
            Padding(
              padding: EdgeInsets.only(left: subSectionPadding),
              child: SectionTitle(
                title: "Programming Languages",
                subSection: true,
              ),
            ),
            SkillsGrid(skillList: progLangList),
            Padding(
              padding: EdgeInsets.only(left: subSectionPadding),
              child: SectionTitle(
                title: "Tools for Web Apps",
                subSection: true,
              ),
            ),
            SkillsGrid(skillList: webAppsList),
            Padding(
              padding: EdgeInsets.only(left: subSectionPadding),
              child: SectionTitle(
                title: "Tools for Game Design",
                subSection: true,
              ),
            ),
            SkillsGrid(skillList: gameDesList),
            Padding(
              padding: EdgeInsets.only(left: subSectionPadding),
              child: SectionTitle(
                title: "Other Technologies",
                subSection: true,
              ),
            ),
            SkillsGrid(skillList: otherSkillsList),
          ]),
        ));
  }
}
