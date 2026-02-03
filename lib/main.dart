import 'package:flutter/material.dart';
import 'home/home_view.dart';
import 'home/home_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = HomeController();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeView(controller: homeController),
    );
  }
}
