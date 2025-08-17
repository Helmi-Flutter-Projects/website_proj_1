import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/cus_backgrounds.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';
import 'package:website_proj_1/pages/projects/proj_card_button.dart';
import 'package:website_proj_1/pages/projects/proj_card_desc.dart';
import 'package:website_proj_1/pages/projects/proj_card_title.dart';
import 'package:website_proj_1/pages/projects/proj_card_used_tech.dart';
import 'package:website_proj_1/pages/projects/proj_card_used_title.dart';
import 'package:website_proj_1/pages/projects/project_class.dart';

class ProjectCard extends StatelessWidget {
  final Project project;
  const ProjectCard({super.key, required this.project});

  // Size _getSizes() {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: expBackground,
      // margin: contentPadding,
      margin: (currentWidth < mobileWidth)
          ? mobileContentPadding
          : destopContentPadding,
      width: double.infinity,
      child: ClipRRect(
          borderRadius: BorderRadius.circular(expBackgroundRadius - 4.0),
          child: Column(
            children: [
              // ShaderMask(
              //   shaderCallback: (Rect bounds) {
              //     return LinearGradient(
              //       colors: <Color>[
              //         Colors.transparent,
              //         Colors.white,
              //       ],
              //       stops: [0.37, 0.6],
              //     ).createShader(Offset.zero & bounds.size);
              //   },
              //   child: Container(
              //     width: double.infinity,
              //     height: 200,
              //     decoration: BoxDecoration(boxShadow: [
              //       BoxShadow(
              //         color: Colors.black.withAlpha(100),
              //         blurRadius: 10,
              //         spreadRadius: 5,
              //         offset: Offset(330, 2),
              //       )
              //     ]),
              //     child: Stack(
              //       alignment: Alignment.center,
              //       fit: StackFit.loose,
              //       children: [
              //         Positioned(
              //           top: -50,
              //           right: -100,
              //           child: Image(
              //             image:
              //                 AssetImage('assets/projects/unity_pic_1.png'),
              //             fit: BoxFit.fill,
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
              Container(
                // alignment: Alignment.bottomCenter,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                width: double.infinity,
                child: Column(
                  children: [
                    Align(
                        alignment: Alignment.centerLeft,
                        child: ProjCardTitle(title: project.title!)),
                    Row(
                      children: [
                        // Left side
                        Expanded(
                          flex: 3,
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: Column(
                              spacing: 8.0,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ProjCardDesc(description: project.description!),
                                ProjCardButton(
                                  scheme: project.scheme!,
                                  host: project.host!,
                                  path: project.path!,
                                ),
                              ],
                            ),
                          ),
                        ),
                        // Right side
                        Expanded(
                            flex: 1,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 16.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ProjCardUsedTitle(),
                                  for (String used in project.used!)
                                    ProjCardUsedTech(usedTech: used),
                                ],
                              ),
                            )),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          )),
    );
  }
}
