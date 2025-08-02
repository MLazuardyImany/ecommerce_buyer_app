// lib/models/login_model.dart

class LoginModel {
  // Properti untuk menyimpan data input dari form login
  String usernameOrEmail = '';
  String password = '';

  // Properti untuk mengontrol visibilitas password (ikon mata)
  bool isPasswordVisible = false;

  LoginModel();
}