// lib/models/edit_profile_model.dart

import 'dart:io'; // Untuk File
import 'package:buyer_app/models/user_model.dart'; // Sesuaikan

class EditProfileModel {
  UserModel? initialUser; // Data user saat halaman dibuka
  File? newProfileImage;  // File gambar baru yang dipilih dari galeri/kamera

  // Controller untuk input field
  String currentFullName = '';
  String currentEmail = '';
  String currentPhoneNumber = '';

  EditProfileModel();
}