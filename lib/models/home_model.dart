// lib/models/home_model.dart

import 'package:buyer_app/models/product_model.dart'; // Sesuaikan

class HomeModel {
  String userName = 'Ardy'; // Data dummy untuk nama user
  String greeting = 'Testing!'; // Data dummy untuk salam

  // Untuk kategori yang dipilih
  String selectedCategory = 'All'; // Default

  // Daftar produk populer
  List<ProductModel> popularProducts = [];

  // Index untuk Bottom Navigation Bar
  int bottomNavIndex = 0;

  HomeModel();
}