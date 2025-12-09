import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/meal_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MealApp());
}

class MealApp extends StatelessWidget {
  const MealApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MealProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Meal Explorer',
        theme: ThemeData(
          primarySwatch: Colors.deepOrange,
          useMaterial3: false,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
