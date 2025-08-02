// lib/controllers/register_controller.dart

import 'package:flutter/material.dart';
import 'package:buyer_app/models/register_model.dart'; // Sesuaikan dengan nama package Anda

class RegisterController {
  final RegisterModel _model = RegisterModel();

  final TextEditingController nameUsernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool get isPasswordVisible => _model.isPasswordVisible;
  bool get isConfirmPasswordVisible => _model.isConfirmPasswordVisible;

  void togglePasswordVisibility() {
    _model.isPasswordVisible = !_model.isPasswordVisible;
  }

  void toggleConfirmPasswordVisibility() {
    _model.isConfirmPasswordVisible = !_model.isConfirmPasswordVisible;
  }

  Future<void> register(BuildContext context) async {
    _model.nameUsername = nameUsernameController.text;
    _model.email = emailController.text;
    _model.password = passwordController.text;
    _model.confirmPassword = confirmPasswordController.text;

    // --- Validasi Sederhana ---
    if (_model.nameUsername.isEmpty || _model.email.isEmpty || _model.password.isEmpty || _model.confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Semua bidang harus diisi')),
      );
      return;
    }

    if (_model.password != _model.confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Konfirmasi password tidak cocok')),
      );
      return;
    }

    // --- Simulasi Proses Register Asynchronous ---
    debugPrint('Mencoba mendaftar dengan:');
    debugPrint('Nama/Username: ${_model.nameUsername}');
    debugPrint('Email: ${_model.email}');
    debugPrint('Password: ${_model.password}');

    // Tampilkan loading indicator (opsional)
    // showDialog(
    //   context: context,
    //   builder: (context) => const Center(child: CircularProgressIndicator()),
    // );

    await Future.delayed(const Duration(seconds: 2)); // Simulasi API call

    // Navigator.pop(context); // Tutup loading indicator (jika ada)

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pendaftaran Berhasil!')),
    );
    debugPrint('Pendaftaran Berhasil!');

    // Setelah registrasi berhasil, navigasi kembali ke halaman login atau langsung ke halaman utama
    Navigator.of(context).pop(); // Kembali ke halaman sebelumnya (LoginView)
    // Atau: Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const MainAppScreen()));
  }

  // Penting: Buang controller ketika tidak lagi dibutuhkan
  void dispose() {
    nameUsernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }
}