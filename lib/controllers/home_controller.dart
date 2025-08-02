// lib/controllers/home_controller.dart

import 'package:flutter/material.dart';
import 'package:buyer_app/models/home_model.dart';
import 'package:buyer_app/models/product_model.dart';
import 'package:buyer_app/services/product_service.dart';
import 'package:buyer_app/views/cart_view.dart'; // <--- TAMBAHKAN IMPORT INI

// <--- TAMBAHKAN IMPORT UNTUK HALAMAN NOTIFIKASI --->
import 'package:buyer_app/views/notification_view.dart';

class HomeController {
  final HomeModel _model = HomeModel();
  final ProductService _productService = ProductService();

  // Getters untuk mengakses data dari model
  String get userName => _model.userName;
  String get greeting => _model.greeting;
  String get selectedCategory => _model.selectedCategory;
  List<ProductModel> get popularProducts => _model.popularProducts;
  int get bottomNavIndex => _model.bottomNavIndex;

  // Controller untuk search bar (opsional, jika ingin menangani logika pencarian di sini)
  final TextEditingController searchController = TextEditingController();

  // Method untuk memuat data produk
  Future<void> loadPopularProducts() async {
    try {
      _model.popularProducts = await _productService.getPopularProducts();
      // Perbarui UI setelah data dimuat (View akan memanggil setState)
    } catch (e) {
      debugPrint('Error loading popular products: $e');
      // Tampilkan pesan error ke pengguna (misal melalui SnackBar)
    }
  }

  // Method untuk mengubah kategori yang dipilih
  void selectCategory(String category) {
    _model.selectedCategory = category;
    // Lakukan filter produk di sini atau panggil ulang service dengan filter kategori
    // Untuk demo ini, kita hanya mengubah state.
  }

  // Method untuk mengubah indeks Bottom Navigation Bar
  void changeBottomNavIndex(int index) {
    _model.bottomNavIndex = index;
    // Logika navigasi ke halaman lain akan ditangani di View atau di sini
  }

  // Method untuk toggle favorit produk
  Future<void> toggleProductFavorite(String productId) async {
    final int index = _model.popularProducts.indexWhere((p) => p.id == productId);
    if (index != -1) {
      final ProductModel product = _model.popularProducts[index];
      try {
        final bool newStatus = await _productService.toggleFavorite(productId, product.isFavorite);
        _model.popularProducts[index] = product.copyWith(isFavorite: newStatus);
        // Perbarui UI (View akan memanggil setState)
      } catch (e) {
        debugPrint('Failed to toggle favorite: $e');
        // Handle error
      }
    }
  }

  // Metode untuk menangani klik ikon notifikasi
  // <--- UBAH KODE DI BAWAH INI --->
  void onNotificationTap(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const NotificationView(),
      ),
    );
  }

  // Metode untuk menangani klik ikon keranjang
  void onShoppingCartTap(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const CartView(),
      ),
    );
  }

  // Penting: Buang controller ketika tidak lagi dibutuhkan
  void dispose() {
    searchController.dispose();
  }
}