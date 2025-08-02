// lib/controllers/profile_controller.dart

import 'package:buyer_app/views/login_view.dart';
import 'package:flutter/material.dart';
import 'package:buyer_app/models/profile_model.dart'; // Sesuaikan
import 'package:buyer_app/models/user_model.dart'; // Sesuaikan
import 'package:buyer_app/services/user_service.dart'; // Sesuaikan
import 'package:buyer_app/views/edit_profile_view.dart'; // Sesuaikan

class ProfileController {
  final ProfileModel _model = ProfileModel();
  final UserService _userService = UserService();

  // Getter untuk mengakses data user
  UserModel? get currentUser => _model.currentUser;

  // Method untuk memuat data user
  Future<void> loadUserProfile() async {
    try {
      _model.currentUser = await _userService.getLoggedInUser();
      // Notify listeners (View akan memanggil setState)
    } catch (e) {
      debugPrint('Error loading user profile: $e');
      // Tampilkan pesan error ke pengguna
    }
  }

  // Method untuk navigasi ke halaman Edit Profile
  // <--- UBAH DI SINI: DARI 'void' MENJADI 'Future<UserModel?>' --->
  Future<UserModel?> navigateToEditProfile(BuildContext context) async {
    // Pastikan ada data user sebelum navigasi
    if (_model.currentUser != null) {
      final updatedUser = await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => EditProfileView(user: _model.currentUser!),
        ),
      );

      // Jika user mengedit dan menyimpan perubahan, kembalikan user yang diperbarui
      if (updatedUser != null && updatedUser is UserModel) {
        // Karena data di UserService _loggedInUser adalah shared, ini akan otomatis terupdate.
        // Tidak perlu await loadUserProfile() di sini karena View yang akan memuat ulang
        return updatedUser; // <--- TAMBAHKAN BARIS INI UNTUK MENGEMBALIKAN NILAI
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal memuat data profil. Mohon coba lagi.')),
      );
    }
    return null; // <--- TAMBAHKAN BARIS INI UNTUK MENGEMBALIKAN NULL JIKA TIDAK ADA PERUBAHAN/GAGAL
  }

  void onMyOrdersTap(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Navigasi ke My Orders')),
    );
    // TODO: Implement navigasi ke halaman My Orders
  }

  void onShippingAddressTap(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Navigasi ke Shipping Address')),
    );
    // TODO: Implement navigasi ke halaman Shipping Address
  }

  void onHelpCenterTap(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Navigasi ke Help Center')),
    );
    // TODO: Implement navigasi ke halaman Help Center
  }

  void onLogoutTap(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Melakukan Logout...')),
    );
    // TODO: Implementasi logika logout (hapus token, navigasi ke LoginView)
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginView()), // Kembali ke login
          (Route<dynamic> route) => false, // Hapus semua rute sebelumnya
    );
  }
}