// lib/models/user_model.dart

class UserModel {
  String fullName;
  String email;
  String phoneNumber;
  String? profileImageUrl; // Bisa null jika belum ada foto profil

  UserModel({
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    this.profileImageUrl,
  });

  // Contoh factory constructor untuk parsing dari JSON (jika dari backend)
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      fullName: json['fullName'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      profileImageUrl: json['profileImageUrl'],
    );
  }

  // Untuk mengubah data user (digunakan di Edit Profile)
  UserModel copyWith({
    String? fullName,
    String? email,
    String? phoneNumber,
    String? profileImageUrl,
  }) {
    return UserModel(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
    );
  }
}