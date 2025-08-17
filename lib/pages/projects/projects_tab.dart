import 'package:flutter/material.dart';
import 'package:sliver_tools/sliver_tools.dart';
import 'package:website_proj_1/custom_classes/cus_backgrounds.dart';
import 'package:website_proj_1/custom_classes/section_title.dart';
import 'package:website_proj_1/pages/display_response/responsive_var.dart';
import 'package:website_proj_1/pages/projects/project_card.dart';
import 'package:website_proj_1/pages/projects/project_class.dart';

class ProjectsTab extends StatelessWidget {
  const ProjectsTab({super.key});

  final hPadding = 100.0;
  final vPadding = 20.0;

  @override
  Widget build(BuildContext context) {
    return DecoratedSliver(
        decoration: baseBackground,
        sliver: SliverPadding(
          padding: (currentWidth < mobileWidth) ? mobilePadding : destopPadding,
          sliver: MultiSliver(children: [
            SectionTitle(title: "Projects"),
            for (Project proj in projList) ProjectCard(project: proj),
          ]),
        ));
  }
}
