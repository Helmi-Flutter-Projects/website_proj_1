import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/constants.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Function(int) onNavMenuTap;

  const CustomAppBar({
    super.key,
    required this.onNavMenuTap,
  });

  @override
  Size get preferredSize => Size.fromHeight(50);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (int index = 0; index < 5; index++)
          Expanded(
            child: TextButton(
                onPressed: () {
                  onNavMenuTap(index);
                },
                child: Text(tabName[index])),
          ),
      ],
    );
  }
}
