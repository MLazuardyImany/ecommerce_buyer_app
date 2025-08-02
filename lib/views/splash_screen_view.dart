// lib/views/splash_screen_view.dart

import 'package:flutter/material.dart';
import 'package:buyer_app/controllers/splash_screen_controller.dart'; // Make sure to replace your_app_name with your actual project name

class SplashScreenView extends StatefulWidget {
  const SplashScreenView({super.key});

  @override
  State<SplashScreenView> createState() => _SplashScreenViewState();
}

class _SplashScreenViewState extends State<SplashScreenView> {
  final SplashScreenController _controller = SplashScreenController();

  @override
  void initState() {
    super.initState();
    // Start the initialization process when the widget is created
    _controller.initializeApp(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF28A745), // The green color from the image
      body: Center(
        child: Row( // <-- Perubahan utama: Menggunakan Row
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center, // Pusatkan secara vertikal
          children: [
            // Your custom bicycle icon, assuming it's an SVG or a custom painter
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15), // Rounded corners like the image
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    'assets/bicycle_icon.png', // Replace with your actual icon path
                    color: const Color(0xFF28A745), // Green color for the icon inside the white box
                  ),
                ),
              ),
            ),
            const SizedBox(width: 20), // <-- Memberi jarak antara ikon dan teks
            Text(
              _controller.appName, // Get app name from the controller
              style: const TextStyle(
                color: Colors.white,
                fontSize: 48, // Adjust font size as needed
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}