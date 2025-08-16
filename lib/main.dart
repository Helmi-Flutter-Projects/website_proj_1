import 'package:flutter/material.dart';
import 'package:website_proj_1/custom_classes/cus_theme.dart';
import 'package:website_proj_1/pages/display_response/response_layout.dart';
import 'package:website_proj_1/pages/display_response/desktop_view.dart';
import 'package:provider/provider.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MyAppState(),
      child: MaterialApp(
        navigatorKey: navigatorKey,
        title: 'Helmi Hernandez - Portfolio',
        theme: cusTheme,
        // home: HomePage(),
        home: ResponseLayout(),
      ),
    );
  }
}

class MyAppState extends ChangeNotifier {}
