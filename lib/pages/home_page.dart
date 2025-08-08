import 'package:flutter/material.dart';
import 'package:website_proj_1/pages/experience/experience_tab.dart';
import 'package:website_proj_1/pages/custom_classes/custom_appbar.dart';
import 'package:website_proj_1/pages/introduction/introduction_tab.dart';
import 'package:website_proj_1/pages/projects/projects_tab.dart';
import 'package:website_proj_1/pages/skills/skills_tab.dart';
import 'package:website_proj_1/pages/contacts/contact_tab.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
              seedColor: const Color.fromARGB(255, 25, 189, 218))),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      home: const HomePage(),
    );
  }

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // navbarKeys will be for navbar butttons going to
  // sections of this page, not external links.
  final List<GlobalKey> navbarKeys = List.generate(5, (index) => GlobalKey());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: CustomScrollView(slivers: [
      SliverAppBar(
        pinned: true,
        expandedHeight: 150,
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
    ]));
  }

  void scrollToSection(int navIndex) {
    final key = navbarKeys[navIndex];
    Scrollable.ensureVisible(key.currentContext!,
        duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
  }
}
