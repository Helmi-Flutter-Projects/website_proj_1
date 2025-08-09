import 'package:flutter/material.dart';
import 'package:website_proj_1/pages/skills/skills_class.dart';

class SkillsCard extends StatelessWidget {
  final int index;
  const SkillsCard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 278,
      height: 313,
      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 10),
      clipBehavior: Clip.antiAlias,
      decoration: ShapeDecoration(
        image: DecorationImage(
          image: NetworkImage("https://placehold.co/278x313"),
          fit: BoxFit.none,
        ),
        shape: RoundedRectangleBorder(
          side: BorderSide(
            width: 8,
            strokeAlign: BorderSide.strokeAlignCenter,
            color: const Color(0xFFFFB87F),
          ),
          borderRadius: BorderRadius.circular(31),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 10,
        children: [
          Container(
            width: double.infinity,
            height: 226,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(skillList[index].imagePath),
                fit: BoxFit.contain,
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0x9E372F29),
                  blurRadius: 4,
                  offset: Offset(4, 4),
                  spreadRadius: 0,
                )
              ],
            ),
          ),
          SizedBox(
            width: 226,
            child: Text(
              'Skill',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: const Color(0xFF372F29),
                fontSize: 48,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w800,
                shadows: [
                  Shadow(
                      offset: Offset(0, 4),
                      blurRadius: 4,
                      color: Color(0xFF000000).withOpacity(0.25))
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
