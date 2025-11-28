import 'package:flutter/material.dart';
import 'package:lab_2_2025_2026/screens/meal_details.dart';
import 'package:lab_2_2025_2026/screens/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TheMeal App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
      ),
      initialRoute: "/",
      routes: {
        "/": (context) => const MyHomePage(title: 'TheMeal App'),
        "/mealDetails": (context) => const MealDetailsPage(),
      },
    );
  }
}
