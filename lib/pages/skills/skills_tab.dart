import 'package:flutter/material.dart';
import 'package:sliver_tools/sliver_tools.dart';
import 'package:website_proj_1/pages/custom_classes/cus_backgrounds.dart';
import 'package:website_proj_1/pages/custom_classes/section_title.dart';
import 'package:website_proj_1/pages/skills/skills_card.dart';
import 'package:website_proj_1/pages/skills/skills_class.dart';
import 'package:website_proj_1/pages/skills/skills_grid.dart';
import 'package:website_proj_1/pages/skills/skills_grid.dart';

class SkillsTab extends StatefulWidget {
  const SkillsTab({super.key});

  @override
  State<SkillsTab> createState() => _SkillsTabState();
}

class _SkillsTabState extends State<SkillsTab> {
  final hPadding = 100.0;
  final vPadding = 20.0;

  @override
  Widget build(BuildContext context) {
    return DecoratedSliver(
        decoration: baseBackground,
        sliver: SliverPadding(
          padding: EdgeInsets.symmetric(
            horizontal: hPadding,
            vertical: vPadding,
          ),
          sliver: MultiSliver(children: [
            SectionTitle(title: "Experience"),
            SectionTitle(
              title: "Programming Languages",
              fontSize: 48.0,
            ),
            SkillsGrid(skillList: progLangList),
            SectionTitle(
              title: "Tools for Web Apps",
              fontSize: 48.0,
            ),
            SkillsGrid(skillList: webAppsList),
            SectionTitle(
              title: "Tools for Game Design",
              fontSize: 48.0,
            ),
            SkillsGrid(skillList: gameDesList),
            SectionTitle(
              title: "Other Technologies",
              fontSize: 48.0,
            ),
            SkillsGrid(skillList: otherSkillsList),
          ]),
        ));
  }
}
