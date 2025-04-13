import 'package:flutter/material.dart';

class BackgroundTab extends StatelessWidget {
  const BackgroundTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
              "Served in the United States Marine Corps as a Jet Engine Mechanic."),
          Text("Studied Game Dev and theatre at MDC."),
          Text("Now I want to be a software developer to support my family."),
        ],
      ),
    );
  }
}
