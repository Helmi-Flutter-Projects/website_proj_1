import 'package:flutter/material.dart';
import 'package:website_proj_1/pages/skills/skills_card.dart';
import 'package:website_proj_1/pages/skills/skills_class.dart';

class SkillsTab extends StatelessWidget {
  const SkillsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.all(20.0),
      sliver: SliverGrid(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          childAspectRatio: 1.0,
          crossAxisCount: 4,
          crossAxisSpacing: 50,
          mainAxisSpacing: 50,
        ),
        delegate: SliverChildBuilderDelegate(childCount: skillList.length,
            (BuildContext context, int index) {
          return SkillsCard(
            index: index,
          );
        }),
      ),
    );
  }
}
