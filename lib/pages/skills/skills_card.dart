import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/cus_backgrounds.dart';
import 'package:website_proj_1/custom_classes/custom_colors.dart';
import 'package:website_proj_1/pages/skills/skills_class.dart';

class SkillsCard extends StatelessWidget {
  final int index;
  final List<Skill> skillList;
  const SkillsCard({super.key, required this.index, required this.skillList});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: expBackground,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // SQL keeps breaking the sizes. Using aspect ratio here helps it keep its proper shape.
            AspectRatio(
              aspectRatio: 1.0,
              child: ColorFiltered(
                colorFilter: (skillList[index].name == "GitHub")
                    ? ColorFilter.mode(Colors.purple, BlendMode.srcATop)
                    : ColorFilter.mode(Colors.transparent, BlendMode.color),
                child: Image.asset(
                  skillList[index].imagePath,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Expanded(
              child: FittedBox(
                fit: BoxFit.fitWidth,
                child: Text(
                  skillList[index].name,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: colSecondaryLight,
                    fontSize: 48,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w800,
                    shadows: [
                      Shadow(
                          offset: Offset(0, 4),
                          blurRadius: 4,
                          color: Color(0xFF000000))
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
