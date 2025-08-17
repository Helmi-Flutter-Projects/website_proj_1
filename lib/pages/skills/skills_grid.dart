import 'package:flutter/material.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';
import 'package:website_proj_1/pages/skills/skills_class.dart';
import 'package:website_proj_1/pages/skills/skills_card.dart';

class SkillsGrid extends StatelessWidget {
  final List<Skill> skillList;

  const SkillsGrid({super.key, required this.skillList});
  final hGridPadding = 50.0;
  final vGridPadding = 20.0;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.symmetric(
        horizontal: hGridPadding,
        vertical: vGridPadding,
      ),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          childAspectRatio: 0.7,
          crossAxisCount: (currentWidth < mobileWidth) ? 3 : 4,
          crossAxisSpacing: 50,
          mainAxisSpacing: 50,
        ),
        delegate: SliverChildBuilderDelegate(childCount: skillList.length,
            (BuildContext context, int index) {
          return SkillsCard(
            index: index,
            skillList: skillList,
          );
        }),
      ),
    );
  }
}
