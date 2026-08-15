import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

class TripCostApp extends StatelessWidget {
  const TripCostApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
      ),
      home: const HomeScreen(),
    );
  }
}