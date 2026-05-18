import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const PinkLocationApp());
}

class PinkLocationApp extends StatelessWidget {
  const PinkLocationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pink Location App',
      theme: ThemeData(
        fontFamily: 'Arial',
      ),
      home: const HomeScreen(),
    );
  }
}