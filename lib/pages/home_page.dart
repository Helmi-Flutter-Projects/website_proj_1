import 'package:flutter/material.dart';
import 'package:website_proj_1/pages/about_tabs/_about_tabbar.dart';
import 'package:website_proj_1/pages/contact_tab.dart';
import 'package:website_proj_1/pages/project_tabs/_projects_tabbar.dart';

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
  @override
  Widget build(BuildContext context) {
    ThemeMode _themeMode = ThemeMode.system;

    void changeTheme(ThemeMode themeMode) {
      setState(() {
        _themeMode = themeMode;
      });
    }

    return DefaultTabController(
        initialIndex: 0,
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text("Helmi Hernandez - Portfolio"),
            centerTitle: true,
            actions: <Widget>[
              ElevatedButton(
                  onPressed: () => changeTheme(ThemeMode.light),
                  child: Text("Light")),
              ElevatedButton(
                  onPressed: () => changeTheme(ThemeMode.dark),
                  child: Text("Dark")),
              ElevatedButton(
                  // TODO: Write Resume button functionality
                  onPressed: () => changeTheme(ThemeMode.dark),
                  child: Text("Resume")),
            ],
            bottom: const TabBar(tabs: <Widget>[
              Tab(text: "About", icon: Icon(Icons.abc)),
              Tab(
                text: "Projects",
                icon: Icon(Icons.home_filled),
              ),
              Tab(text: "Contact", icon: Icon(Icons.confirmation_num)),
            ]),
          ),
          body: const TabBarView(children: <Widget>[
            AboutTabBar(),
            ProjectsTabBar(),
            ContactTab(),
          ]),
        ));
  }
}

class NestedTabBar extends StatefulWidget {
  const NestedTabBar(this.outerTab, {super.key});

  final String outerTab;

  @override
  State<NestedTabBar> createState() => _NestedTabBarState();
}

class _NestedTabBarState extends State<NestedTabBar>
    with TickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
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
            Tab(text: "Overview"),
            Tab(text: "Specification")
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: <Widget>[
              Card(
                margin: const EdgeInsets.all(16.0),
                child: Center(child: Text('${widget.outerTab}: Overview tab')),
              ),
              Card(
                margin: const EdgeInsets.all(16.0),
                child: Center(
                    child: Text("${widget.outerTab}: Specifications tab")),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
