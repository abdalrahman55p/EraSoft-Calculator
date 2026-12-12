import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'core/app_colors.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        primaryColor: AppColors.v24263B,
        scaffoldBackgroundColor: AppColors.n333244,
      ),
      home: HomeScreen(),
    );
  }
}