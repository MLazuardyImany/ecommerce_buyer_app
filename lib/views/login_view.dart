// lib/views/login_view.dart

import 'package:flutter/material.dart';
import 'package:buyer_app/controllers/login_controller.dart'; // Sesuaikan dengan nama package Anda

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final LoginController _controller = LoginController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(''),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Image.asset(
                        'assets/bicycle_icon.png',
                        color: const Color(0xFF28A745),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                const Text(
                  'BanNu',
                  style: TextStyle(
                    color: Color(0xFF28A745),
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 50),

            TextField(
              controller: _controller.usernameEmailController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.person_outline, color: Colors.grey),
                hintText: 'No. handphone / Username / Email',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
                contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 20),

            // Input Password
            TextField(
              controller: _controller.passwordController,
              obscureText: !_controller.isPasswordVisible,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.lock_outline, color: Colors.grey),
                hintText: 'Password',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
                contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                suffixIcon: IntrinsicHeight( // <--- Tambahan untuk mengatur tinggi Row di dalam suffixIcon
                  child: Row( // <-- Perubahan utama: Menggunakan Row
                    mainAxisSize: MainAxisSize.min, // Penting: Agar Row tidak mengambil lebar penuh
                    children: [
                      IconButton(
                        icon: Icon(
                          _controller.isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          setState(() {
                            _controller.togglePasswordVisibility();
                          });
                        },
                      ),
                      // Pembatas Skat Kecil
                      const VerticalDivider(
                        color: Colors.grey, // Warna pembatas
                        thickness: 1,      // Ketebalan pembatas
                        indent: 10,        // Jarak dari atas
                        endIndent: 10,     // Jarak dari bawah
                        width: 20,         // Lebar total yang diambil oleh pembatas
                      ),
                      TextButton(
                        onPressed: () => _controller.forgotPassword(context),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero, // Hapus padding default
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap, // Kurangi area tap
                        ),
                        child: const Text(
                          'Lupa?',
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                      const SizedBox(width: 10), // Sedikit padding di akhir
                    ],
                  ),
                ),
              ),
              keyboardType: TextInputType.text,
            ),
            // SizedBox untuk "Lupa?" yang sebelumnya kini dihapus
            // const SizedBox(height: 10), // Baris ini dihapus

            // Baris ini juga dihapus karena "Lupa?" sudah di dalam suffixIcon
            // Align(
            //   alignment: Alignment.centerRight,
            //   child: TextButton(
            //     onPressed: () => _controller.forgotPassword(context),
            //     child: const Text(
            //       'Lupa?',
            //       style: TextStyle(color: Colors.blue),
            //     ),
            //   ),
            // ),

            const SizedBox(height: 30), // Pastikan spasi ini tetap ada

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () => _controller.login(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF28A745),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 5,
                ),
                child: const Text(
                  'MASUK',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 50),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Belum Punya Akun?',
                  style: TextStyle(color: Colors.grey),
                ),
                TextButton(
                  onPressed: () => _controller.register(context),
                  child: const Text(
                    'Daftar Sekarang',
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}