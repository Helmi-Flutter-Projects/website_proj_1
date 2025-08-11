import 'package:flutter/material.dart';
import 'package:website_proj_1/pages/custom_classes/cus_backgrounds.dart';
import 'package:website_proj_1/pages/custom_classes/custom_colors.dart';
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
    // return Card(
    //   color: colSecondaryDark,
    //   clipBehavior: Clip.antiAlias,
    //   elevation: 1.0,
    //   child: Column(
    //     children: [
    //       Padding(
    //         padding: const EdgeInsets.all(8.0),
    //         child: Image(
    //           image: AssetImage(skillList[index].imagePath),
    //           fit: BoxFit.contain,
    //         ),
    //       ),
    //       Text(
    //         skillList[index].name,
    //         textAlign: TextAlign.center,
    //         style: TextStyle(
    //           color: const Color(0xFF372F29),
    //           fontSize: 48,
    //           fontFamily: 'Inter',
    //           fontWeight: FontWeight.w800,
    //           shadows: [
    //             Shadow(
    //                 offset: Offset(0, 4),
    //                 blurRadius: 4,
    //                 color: Color(0xFF000000))
    //           ],
    //         ),
    //       ),
    //     ],
    //   ),
    // );
    // return Container(
    //   width: double.infinity,
    //   height: 313,
    //   padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 10),
    //   clipBehavior: Clip.antiAlias,
    //   decoration: ShapeDecoration(
    //     image: DecorationImage(
    //       image: NetworkImage("https://placehold.co/278x313"),
    //       fit: BoxFit.none,
    //     ),
    //     shape: RoundedRectangleBorder(
    //       side: BorderSide(
    //         width: 8,
    //         strokeAlign: BorderSide.strokeAlignCenter,
    //         color: const Color(0xFFFFB87F),
    //       ),
    //       borderRadius: BorderRadius.circular(31),
    //     ),
    //   ),
    //   child: Column(
    //     mainAxisSize: MainAxisSize.min,
    //     mainAxisAlignment: MainAxisAlignment.center,
    //     crossAxisAlignment: CrossAxisAlignment.center,
    //     spacing: 10,
    //     children: [
    //       Container(
    //         width: double.infinity,
    //         height: 226,
    //         decoration: BoxDecoration(
    //           image: DecorationImage(
    //             image: AssetImage(skillList[index].imagePath),
    //             fit: BoxFit.contain,
    //           ),
    //           boxShadow: [
    //             BoxShadow(
    //               color: Color(0x9E372F29),
    //               blurRadius: 4,
    //               offset: Offset(4, 4),
    //               spreadRadius: 0,
    //             )
    //           ],
    //         ),
    //       ),
    //       Text(
    //         'Skill',
    //         textAlign: TextAlign.center,
    //         style: TextStyle(
    //           color: const Color(0xFF372F29),
    //           fontSize: 48,
    //           fontFamily: 'Inter',
    //           fontWeight: FontWeight.w800,
    //           shadows: [
    //             Shadow(
    //                 offset: Offset(0, 4),
    //                 blurRadius: 4,
    //                 color: Color(0xFF000000))
    //           ],
    //         ),
    //       ),
    //     ],
    //   ),
    // );
  }
}
