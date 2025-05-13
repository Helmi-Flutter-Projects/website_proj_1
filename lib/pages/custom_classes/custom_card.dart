import 'package:flutter/material.dart';

class CustomCard extends StatefulWidget {
  final String name;

  const CustomCard({super.key, required this.name});

  @override
  State<CustomCard> createState() => _CustomCardState();
}

class _CustomCardState extends State<CustomCard> {
  late bool observed = false;

  bool getObserved() {
    return observed;
  }

  void setObserved() {
    observed = !observed;
  }

  @override
  Widget build(BuildContext context) {
    return Row();
  }
}

// class CustomCard {
//   final String name;
//   late bool observed;

//   CustomCard(this.name) {
//     observed = false;
//   }

//   bool getObserved() {
//     return observed;
//   }

//   void setObserved() {
//     observed = !observed;
//   }
// }
