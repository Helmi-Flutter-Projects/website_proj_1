import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:website_proj_1/pages/old_pages/about_tabs/_about_tabbar.dart';
import 'package:website_proj_1/pages/old_pages/about_tabs/background_tab.dart';
import 'package:website_proj_1/pages/old_pages/about_tabs/introduction_tab.dart';
import 'package:website_proj_1/pages/old_pages/about_tabs/skills_tab.dart';
import 'package:website_proj_1/pages/contact_tab.dart';
import 'package:website_proj_1/pages/old_pages/project_tabs/_projects_tabbar.dart';

class MyHomePageState extends StatefulWidget {
  const MyHomePageState({super.key});

  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
              seedColor: const Color.fromARGB(255, 25, 189, 218))),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      home: const MyHomePageState(),
    );
  }

  @override
  State<MyHomePageState> createState() => _MyHomePageStateState();
}

class _MyHomePageStateState extends State<MyHomePageState> {
  // navbarKeys will be for navbar butttons going to
  // sections of this page, not external links.
  final List<GlobalKey> navbarKeys = List.generate(3, (index) => GlobalKey());

  bool isHoveringLeft = false;
  bool isHoveringRight = false;

  // final List<Skill> skillList = [
  //   Skill('Python', 'assets/skills/python.png'),
  //   Skill('Java', 'assets/skills/java.png'),
  //   Skill('C#', 'assets/skills/c-sharp.png'),
  //   Skill('C++', 'assets/skills/c-.png'),
  //   Skill('Git', 'assets/skills/git_icon.png'),
  //   Skill('HTML', 'assets/skills/html.png'),
  //   Skill('CSS', 'assets/skills/css.png'),
  //   Skill('PostgreSQL', 'assets/skills/postgre.png'),
  //   Skill('SQL', 'assets/skills/sql_icon.png'),
  //   Skill('Visual Studio', 'assets/skills/visual-basic.png'),
  //   Skill('Unity', 'assets/skills/unity.png'),
  //   Skill('Ren\'Py', 'assets/skills/renpy.png'),
  // ];

  var skillList = [
    ['Python', 'assets/skills/python.png'],
    ['Java', 'assets/skills/java.png'],
    ['C#', 'assets/skills/c-sharp.png'],
    ['C++', 'assets/skills/c-.png'],
    ['Git', 'assets/skills/git_icon.png'],
    ['HTML', 'assets/skills/html.png'],
    ['CSS', 'assets/skills/css.png'],
    ['PostgreSQL', 'assets/skills/postgre.png'],
    ['SQL', 'assets/skills/sql_icon.png'],
    ['Visual Studio', 'assets/skills/visual-basic.png'],
    ['Unity', 'assets/skills/unity.png'],
    ['Ren\'Py', 'assets/skills/renpy.png'],
  ];

  // Widget _builtItem(BuildContext context, int index, Animation<double> animation){
  //   return Widget(Skill());
  // }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
          body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            iconTheme: IconThemeData(
              color: Colors.black,
            ),
            pinned: true,
            expandedHeight: 250,
            toolbarHeight: 100,
            flexibleSpace: FlexibleSpaceBar(
              title: Center(child: Text("Helmi Hernandez - Portfolio")),
            ),
            bottom: TabBar(tabs: <Widget>[
              Tab(
                text: "Tab 1",
              ),
              Tab(
                text: "Tab 2",
              ),
              Tab(
                text: "Tab 3",
              ),
            ]),
          ),
          SliverToBoxAdapter(
            child: IntroductionTab(),
          ),
          SliverToBoxAdapter(
            child: BackgroundTab(),
          ),
          SliverToBoxAdapter(
            child: SkillsTab(),
          ),
          // SliverAnimatedGrid(
          //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          //       childAspectRatio: 1,
          //       crossAxisCount: 4,
          //       crossAxisSpacing: 50,
          //       mainAxisSpacing: 50,
          //     ),
          //     itemBuilder: AnimatedItemBuilder(context, index, ),
          // ),
          SliverFillRemaining(),
        ],
      )),
    );
  }
}

typedef AnimatedItemBuilder = Widget Function(
    BuildContext context, int index, Animation<double> animation);
