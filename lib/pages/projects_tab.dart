import 'package:flutter/material.dart';
import 'package:website_proj_1/pages/custom_classes/custom_card.dart';

class ProjectsTab extends StatefulWidget {
  const ProjectsTab({super.key});

  @override
  State<ProjectsTab> createState() => _ProjectsTabState();
}

class _ProjectsTabState extends State<ProjectsTab>
    with TickerProviderStateMixin {
  // final List<CustomCard> projectList = [
  //   CustomCard(
  //     name: 'Project 1',
  //   ),
  //   CustomCard(
  //     name: 'Project 2',
  //   ),
  // ];
  final List<CustomCard> projectList = [
    CustomCard(
      'Project 1',
    ),
    CustomCard(
      'Project 2',
    ),
  ];

  // late final AnimationController _controller = AnimationController(
  //   duration: Duration(seconds: 1),
  //   vsync: this,
  // );

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;
    final r = (primaryColor.r * 255).round();
    final g = (primaryColor.g * 255).round();
    final b = (primaryColor.b * 255).round();

    return SliverList(
        delegate: SliverChildBuilderDelegate(childCount: projectList.length,
            (BuildContext context, int index) {
      return MouseRegion(
        onEnter: (event) => {
          setState(() {
            // projectList[index].setObserved();
            projectList[index].setObserved();
          })
        },
        onExit: (event) => {
          setState(() {
            projectList[index].setObserved();
          })
        },
        child: SizedBox(
          height: 250,
          child: AnimatedScale(
            scale: projectList[index].getObserved() ? 0.8 : 1,
            duration: Duration(milliseconds: 250),
            child: AnimatedContainer(
              alignment: Alignment.center,
              duration: Duration(milliseconds: 250),
              foregroundDecoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(12)),
                color: projectList[index].getObserved()
                    ? Color.fromARGB(150, r, g, b)
                    : null,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Text("Project ${index + 1}")],
              ),
            ),
          ),
        ),
      );
    }));
  }
}

class CustomCard {
  final String name;
  late bool observed;

  CustomCard(this.name) {
    observed = false;
  }

  bool getObserved() {
    return observed;
  }

  void setObserved() {
    observed = !observed;
  }
}
