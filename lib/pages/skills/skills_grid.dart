import 'package:flutter/material.dart';
import 'package:website_proj_1/pages/skills/skills_class.dart';
import 'package:website_proj_1/pages/skills/skills_card.dart';

class SkillsGrid extends StatelessWidget {
  final List<Skill> skillList;

  const SkillsGrid({super.key, required this.skillList});
  final hPadding = 100.0;
  final vPadding = 20.0;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.symmetric(
        horizontal: hPadding,
        vertical: vPadding,
      ),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          // Need to lower the ratio. Images overflow otherwise.
          // childAspectRatio: 0.9,
          childAspectRatio: 0.7,
          crossAxisCount: 4,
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
