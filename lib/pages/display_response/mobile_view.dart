import 'package:flutter/material.dart';
import 'package:website_proj_1/mobile_drawer.dart';
import 'package:website_proj_1/pages/experience/experience_tab.dart';
import 'package:website_proj_1/pages/introduction/introduction_tab.dart';
import 'package:website_proj_1/pages/projects/projects_tab.dart';
import 'package:website_proj_1/pages/skills/skills_tab.dart';
import 'package:website_proj_1/pages/contacts/contact_tab.dart';

class MobileView extends StatefulWidget {
  const MobileView({super.key});

  @override
  State<MobileView> createState() => _MobileViewState();
}

class _MobileViewState extends State<MobileView> {
  final List<GlobalKey> navbarKeys = List.generate(5, (index) => GlobalKey());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MobileDrawer(
        onNavMenuTap: (int navIndex) {
          scrollToSection(navIndex);
        },
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            expandedHeight: 100,
            flexibleSpace: Expanded(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                // child: FittedBox(
                //   fit: BoxFit.fitWidth,
                //   child: Text("Helmi Hernandez - Portfolio"),
                // ),
              ),
            ),
          ),
          IntroductionTab(
            key: navbarKeys[0],
          ),
          ExperienceTab(
            key: navbarKeys[1],
          ),
          SkillsTab(
            key: navbarKeys[2],
          ),
          ProjectsTab(
            key: navbarKeys[3],
          ),
          ContactsTab(
            key: navbarKeys[4],
          ),
        ],
      ),
    );
  }

  void scrollToSection(int navIndex) {
    final key = navbarKeys[navIndex];
    Scrollable.ensureVisible(key.currentContext!,
        duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
  }
}
