import 'package:flutter/material.dart';
import 'package:website_proj_1/pages/experience/experience_tab.dart';
import 'package:website_proj_1/custom_classes/custom_appbar.dart';
import 'package:website_proj_1/pages/introduction/introduction_tab.dart';
import 'package:website_proj_1/pages/projects/projects_tab.dart';
import 'package:website_proj_1/pages/skills/skills_tab.dart';
import 'package:website_proj_1/pages/contacts/contacts_tab.dart';

class DesktopView extends StatefulWidget {
  const DesktopView({super.key});

  @override
  State<DesktopView> createState() => _DesktopViewState();
}

class _DesktopViewState extends State<DesktopView> {
  // navbarKeys will be for navbar butttons going to
  // sections of this page, not external links.
  final List<GlobalKey> navbarKeys = List.generate(5, (index) => GlobalKey());

  @override
  Widget build(BuildContext context) {
    return SelectionArea(
      child: Scaffold(
          body: CustomScrollView(slivers: [
        SliverAppBar(
          pinned: true,
          expandedHeight: 120,
          toolbarHeight: 50,
          flexibleSpace: FlexibleSpaceBar(
            title: Center(child: Text("Helmi Hernandez - Portfolio")),
          ),
          bottom: CustomAppBar(
            onNavMenuTap: (int navIndex) {
              scrollToSection(navIndex);
            },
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
      ])),
    );
  }

  void scrollToSection(int navIndex) {
    final key = navbarKeys[navIndex];
    Scrollable.ensureVisible(key.currentContext!,
        duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
  }
}
