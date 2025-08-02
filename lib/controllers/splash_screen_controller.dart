// lib/controllers/splash_screen_controller.dart

import 'package:flutter/material.dart';
import 'package:buyer_app/models/splash_screen_model.dart'; // Sesuaikan dengan nama package Anda
import 'package:buyer_app/views/login_view.dart'; // <-- Import halaman login

class SplashScreenController {
  final SplashScreenModel _model = SplashScreenModel();

  String get appName => _model.appName;
  String get appVersion => _model.appVersion;

  Future<void> initializeApp(BuildContext context) async {
    // Simulasi beberapa pekerjaan, e.g., loading data atau penundaan
    await Future.delayed(const Duration(seconds: 3)); // Tampilkan splash selama 3 detik

    // Setelah penundaan, navigasi ke halaman login
    // Gunakan pushReplacement untuk mencegah pengguna kembali ke splash screen
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const LoginView()), // <-- Navigasi ke LoginView
    );
  }
}