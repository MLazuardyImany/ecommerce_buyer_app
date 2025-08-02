import 'package:flutter/material.dart';
import 'package:buyer_app/views/splash_screen_view.dart'; // Make sure to replace your_app_name with your actual project name

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BanNu App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const SplashScreenView(), // Your splash screen is the initial view
      debugShowCheckedModeBanner: false,
    );
  }
}