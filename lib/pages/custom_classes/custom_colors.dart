import 'package:flutter/material.dart';

class MyWidget extends StatelessWidget implements Theme {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }

  @override
  // TODO: implement child
  Widget get child => throw UnimplementedError();

  @override
  // TODO: implement data
  ThemeData get data => throw UnimplementedError();
}
