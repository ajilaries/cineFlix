import 'package:flutter/material.dart';
import 'core/theme.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const CineFlixApp());
}

class CineFlixApp extends StatelessWidget {
  const CineFlixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "CineFlix",
      theme: appTheme,
      home: const HomeScreen(),
    );
  }
}
