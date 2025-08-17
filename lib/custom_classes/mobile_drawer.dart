import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/constants.dart';

class MobileDrawer extends StatelessWidget {
  final Function(int) onNavMenuTap;

  const MobileDrawer({super.key, required this.onNavMenuTap});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          for (int i = 0; i < tabName.length; i++)
            Expanded(
              child: TextButton(
                  style: TextButton.styleFrom(
                    minimumSize: Size(double.infinity, 50),
                    maximumSize: Size(double.infinity, 100),
                  ),
                  onPressed: () {
                    onNavMenuTap(i);
                  },
                  child: Text(
                    tabName[i],
                    style: TextStyle(
                        color: colPrimaryDark,
                        fontSize: 48,
                        fontWeight: FontWeight.bold),
                  )),
            ),
        ],
      ),
    );
  }
}
