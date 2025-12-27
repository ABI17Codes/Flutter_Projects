import 'package:eduapp/views/home_screen.dart';
import 'package:flutter/material.dart';

class AppRouter {
  static const String home = "/home";

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      default:
        return MaterialPageRoute(
          builder: (context) => const Scaffold(
            body: Center(child: Text("404 Not Found Page...")),
          ),
        );
    }
  }
}
