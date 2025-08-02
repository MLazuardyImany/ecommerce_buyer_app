// lib/services/user_service.dart

import 'dart:io';
import 'package:buyer_app/models/user_model.dart'; // Sesuaikan

// Untuk simulasi data user (di aplikasi nyata ini akan dari database/API)
UserModel _loggedInUser = UserModel(
  fullName: 'Alex Johnson',
  email: 'alex.johnson@example.com',
  phoneNumber: '+1 234 567 890',
  profileImageUrl: 'https://via.placeholder.com/150/0000FF/FFFFFF?text=Alex', // Ganti dengan URL gambar Alex Johnson
);

class UserService {
  Future<UserModel> getLoggedInUser() async {
    // Simulasi penundaan jaringan
    await Future.delayed(const Duration(milliseconds: 500));
    return _loggedInUser;
  }

  Future<void> updateUserDetails(UserModel updatedUser) async {
    // Simulasi penundaan jaringan
    await Future.delayed(const Duration(seconds: 1));
    // Di aplikasi nyata, Anda akan mengirim permintaan PUT/POST ke backend di sini
    _loggedInUser = updatedUser; // Perbarui data dummy di sini
    print('User details updated to: ${updatedUser.fullName}, ${updatedUser.email}');
  }

  // Di aplikasi nyata, Anda akan memiliki metode untuk mengunggah gambar ke penyimpanan cloud
  Future<String> uploadProfileImage(File imageFile) async {
    await Future.delayed(const Duration(seconds: 1));
    // Simulasi URL gambar setelah diunggah
    return 'https://via.placeholder.com/150/FF0000/FFFFFF?text=New+Image'; // Ganti dengan URL gambar asli setelah diunggah
  }
}