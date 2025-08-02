// lib/controllers/login_controller.dart

import 'package:flutter/material.dart';
// GANTI 'your_app_name' DENGAN NAMA PROJECT ANDA YANG SEBENARNYA
import 'package:buyer_app/models/login_model.dart';
import 'package:buyer_app/views/register_view.dart';
import 'package:buyer_app/views/home_view.dart';

class LoginController {
  // --- BAGIAN INI YANG HILANG ATAU TIDAK TERDEKLARASI DENGAN BENAR ---
  final LoginModel _model = LoginModel(); // <-- PASTIKAN BARIS INI ADA
  final TextEditingController usernameEmailController = TextEditingController(); // <-- PASTIKAN BARIS INI ADA
  final TextEditingController passwordController = TextEditingController(); // <-- PASTIKAN BARIS INI ADA
  // -----------------------------------------------------------------

  // Getter untuk mengakses visibilitas password dari model
  bool get isPasswordVisible => _model.isPasswordVisible;

  // Method untuk mengubah visibilitas password
  void togglePasswordVisibility() {
    _model.isPasswordVisible = !_model.isPasswordVisible;
  }

  // Method untuk menangani proses login
  Future<void> login(BuildContext context) async {
    _model.usernameOrEmail = usernameEmailController.text; // Baris 12 (seperti di screenshot)
    _model.password = passwordController.text;             // Baris 13 (seperti di screenshot)

    // --- Validasi Sederhana ---
    if (_model.usernameOrEmail.isEmpty || _model.password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Username/Email dan Password tidak boleh kosong')),
      );
      return;
    }

    // --- Simulasi Proses Login Asynchronous ---
    debugPrint('Mencoba login dengan:');
    debugPrint('Username/Email: ${_model.usernameOrEmail}');
    debugPrint('Password: ${_model.password}');

    await Future.delayed(const Duration(seconds: 2));

    // --- Contoh Logika Sukses/Gagal ---
    if (_model.usernameOrEmail == 'test' && _model.password == 'password') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Login Berhasil!')),
      );
      debugPrint('Login Berhasil!');
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomeView()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Username/Email atau Password salah')),
      );
      debugPrint('Login Gagal.');
    }
  }

  // Method untuk menangani lupa password
  void forgotPassword(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Navigasi ke halaman Lupa Password')),
    );
  }

  // Method untuk menangani daftar sekarang (register)
  void register(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const RegisterView()),
    );
  }

  // Penting: Buang controller ketika tidak lagi dibutuhkan untuk mencegah memory leaks
  void dispose() {
    usernameEmailController.dispose();
    passwordController.dispose();
  }
}