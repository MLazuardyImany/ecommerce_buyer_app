// lib/controllers/edit_profile_controller.dart

import 'package:flutter/material.dart';
import 'package:buyer_app/models/edit_profile_model.dart'; // Sesuaikan
import 'package:buyer_app/models/user_model.dart'; // Sesuaikan
import 'package:buyer_app/services/user_service.dart'; // Sesuaikan
import 'package:image_picker/image_picker.dart'; // Untuk Image Picker
import 'dart:io'; // Untuk File

class EditProfileController {
  final EditProfileModel _model = EditProfileModel();
  final UserService _userService = UserService();
  final ImagePicker _picker = ImagePicker();

  // TextEditingController
  late TextEditingController fullNameController;
  late TextEditingController emailController;
  late TextEditingController phoneNumberController;

  // Getter
  File? get newProfileImage => _model.newProfileImage;
  UserModel? get initialUser => _model.initialUser;

  // Inisialisasi controller dengan data awal
  void initialize(UserModel user) {
    _model.initialUser = user;
    fullNameController = TextEditingController(text: user.fullName);
    emailController = TextEditingController(text: user.email);
    phoneNumberController = TextEditingController(text: user.phoneNumber);

    _model.currentFullName = user.fullName;
    _model.currentEmail = user.email;
    _model.currentPhoneNumber = user.phoneNumber;
  }

  // Method untuk memilih gambar dari galeri atau kamera
  Future<void> pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      _model.newProfileImage = File(pickedFile.path);
      // Notify listeners (View akan memanggil setState)
    }
  }

  // Method untuk menyimpan perubahan profil
  Future<void> saveChanges(BuildContext context) async {
    // Update model dengan nilai terbaru dari controller
    _model.currentFullName = fullNameController.text;
    _model.currentEmail = emailController.text;
    _model.currentPhoneNumber = phoneNumberController.text;

    if (_model.currentFullName.isEmpty || _model.currentEmail.isEmpty || _model.currentPhoneNumber.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Semua bidang harus diisi.')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Menyimpan perubahan...')),
    );

    try {
      String? imageUrlToSave = _model.initialUser?.profileImageUrl;

      // Jika ada gambar baru, upload dulu
      if (_model.newProfileImage != null) {
        imageUrlToSave = await _userService.uploadProfileImage(_model.newProfileImage!);
      }

      // Buat objek UserModel yang diperbarui
      final updatedUser = UserModel(
        fullName: _model.currentFullName,
        email: _model.currentEmail,
        phoneNumber: _model.currentPhoneNumber,
        profileImageUrl: imageUrlToSave,
      );

      // Kirim data yang diperbarui ke service (simulasi backend)
      await _userService.updateUserDetails(updatedUser);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profil berhasil diperbarui!')),
      );

      // Kembali ke halaman Profile dengan data yang diperbarui
      Navigator.of(context).pop(updatedUser);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyimpan profil: $e')),
      );
    }
  }

  // Penting: Buang controller ketika tidak lagi dibutuhkan
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneNumberController.dispose();
  }
}