// lib/services/product_service.dart

import 'package:buyer_app/models/product_model.dart';
import 'package:flutter/cupertino.dart'; // Sesuaikan

class ProductService {
  Future<List<ProductModel>> getPopularProducts() async {
    // Simulasi penundaan jaringan
    await Future.delayed(const Duration(seconds: 1));

    // Data dummy yang akan digantikan oleh data dari backend Anda
    return [
      ProductModel(
        id: 'p1',
        name: 'Shoes',
        category: 'Footwear',
        imageUrl: 'https://via.placeholder.com/150/0000FF/FFFFFF?text=Shoes', // Ganti dengan URL gambar asli
        originalPrice: 189.00,
        discountedPrice: 69.00,
        discountPercentage: 63,
      ),
      ProductModel(
        id: 'p2',
        name: 'Laptop',
        category: 'Electronics',
        imageUrl: 'https://via.placeholder.com/150/FF0000/FFFFFF?text=Laptop', // Ganti dengan URL gambar asli
        originalPrice: 150.00,
        discountedPrice: 88.00,
        discountPercentage: 41,
      ),
      ProductModel(
        id: 'p3',
        name: 'White Sneakers',
        category: 'Footwear',
        imageUrl: 'https://via.placeholder.com/150/00FF00/FFFFFF?text=Sneakers', // Ganti dengan URL gambar asli
        originalPrice: 120.00,
        discountedPrice: 80.00,
        discountPercentage: 33,
      ),
      ProductModel(
        id: 'p4',
        name: 'Running Shoes',
        category: 'Footwear',
        imageUrl: 'https://via.placeholder.com/150/FFFF00/000000?text=Running+Shoes', // Ganti dengan URL gambar asli
        originalPrice: 90.00,
        discountedPrice: 60.00,
        discountPercentage: 30,
      ),
      // Tambahkan lebih banyak produk jika diperlukan
    ];
  }

  // Metode untuk simulasi toggle favorit (ini akan memodifikasi state lokal untuk demo)
  Future<bool> toggleFavorite(String productId, bool currentStatus) async {
    await Future.delayed(const Duration(milliseconds: 300)); // Simulasi API call
    // Di aplikasi nyata, Anda akan mengirim permintaan ke backend di sini
    debugPrint('Toggle favorite for $productId to ${!currentStatus}');
    return !currentStatus; // Kembalikan status baru
  }
}