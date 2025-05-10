import 'package:flutter/material.dart';
import 'package:website_proj_1/pages/old_pages/about_tabs/background_tab.dart';
import 'package:website_proj_1/pages/old_pages/about_tabs/introduction_tab.dart';
import 'package:website_proj_1/pages/old_pages/about_tabs/skills_tab.dart';

class AboutTabBar extends StatefulWidget {
  const AboutTabBar({super.key});

  @override
  State<AboutTabBar> createState() => _AboutTabBarState();
}

class _AboutTabBarState extends State<AboutTabBar>
    with TickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this, initialIndex: 2);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        TabBar.secondary(
          controller: _tabController,
          tabs: const <Widget>[
            Tab(text: "Introduction"),
            Tab(text: "Background"),
            Tab(text: "Skills"),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: <Widget>[
              IntroductionTab(),
              BackgroundTab(),
              SkillsTab(),
            ],
          ),
        ),
      ],
    );
  }
}
