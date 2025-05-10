import 'package:flutter/material.dart';
import 'package:website_proj_1/pages/old_pages/project_tabs/flutter_tab.dart';
import 'package:website_proj_1/pages/old_pages/project_tabs/renpy_project_tab.dart';
import 'package:website_proj_1/pages/old_pages/project_tabs/unity_controller_tab.dart';

class ProjectsTabBar extends StatefulWidget {
  const ProjectsTabBar({super.key});

  @override
  State<ProjectsTabBar> createState() => _ProjectsTabBarState();
}

class _ProjectsTabBarState extends State<ProjectsTabBar>
    with TickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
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
            Tab(text: "Flutter Website"),
            Tab(text: "Unity Character Controller"),
            Tab(text: "Project 2"),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: <Widget>[
              FlutterTab(),
              UnityControllerTab(),
              RenpyProjectTab(),
            ],
          ),
        ),
      ],
    );
  }
}
