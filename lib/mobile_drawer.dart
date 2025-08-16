import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/constants.dart';

class MobileDrawer extends StatelessWidget {
  final Function(int) onNavMenuTap;

  const MobileDrawer({super.key, required this.onNavMenuTap});

  // void scrollToSection(int navIndex) {
  //   final key = navbarKeys[navIndex];
  //   Scrollable.ensureVisible(key.currentContext!,
  //       duration: Duration(milliseconds: 500), curve: Curves.easeInOut);
  // }

  @override
  Widget build(BuildContext context) {
    // var tabName = [
    //   "Introduction",
    //   "Experience",
    //   "Skills",
    //   "Projects",
    //   "Contacts",
    // ];

    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(child: Text("Drawer Header")),
          for (int i = 0; i < tabName.length; i++)
            TextButton(
                onPressed: () {
                  onNavMenuTap(i);
                },
                child: Text(tabName[i])),
        ],
      ),
    );
  }
}
