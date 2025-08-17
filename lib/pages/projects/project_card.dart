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

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: expBackground,
      margin: (currentWidth < mobileWidth)
          ? mobileContentPadding
          : destopContentPadding,
      width: double.infinity,
      child: ClipRRect(
          borderRadius: BorderRadius.circular(expBackgroundRadius - 4.0),
          child: Column(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                width: double.infinity,
                child: Column(
                  children: [
                    Align(
                        alignment: Alignment.centerLeft,
                        child: ProjCardTitle(title: project.title!)),
                    (currentWidth < mobileWidth)
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ProjCardDesc(description: project.description!),
                              SizedBox(
                                height: 25,
                              ),
                              ProjCardUsedTitle(),
                              Wrap(
                                spacing: 25,
                                children: [
                                  for (String used in project.used!)
                                    ProjCardUsedTech(usedTech: used),
                                ],
                              ),
                              ProjCardButton(
                                scheme: project.scheme!,
                                host: project.host!,
                                path: project.path!,
                              )
                            ],
                          )
                        : Row(
                            children: [
                              // Left side
                              Expanded(
                                flex: 3,
                                child: Align(
                                  alignment: Alignment.topLeft,
                                  child: Column(
                                    spacing: 8.0,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Description
                                      ProjCardDesc(
                                          description: project.description!),
                                      // Link Button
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Used Section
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
