// lib/controllers/wishlist_controller.dart

import 'package:flutter/material.dart';
import 'package:buyer_app/models/product_model.dart';

class WishlistController extends ChangeNotifier {
  // Data produk favorit (kita buat data dummy)
  List<ProductModel> _wishlistItems = [
    // Contoh produk favorit (menggunakan ProductModel yang sudah ada)
    ProductModel(
      id: '4',
      name: 'Puma Shoes',
      category: 'Footwear',
      imageUrl: 'https://images.unsplash.com/photo-1600185365483-26cb858da395',
      originalPrice: 130.00,
      discountedPrice: 99.00,
      discountPercentage: 24,
      isFavorite: true,
    ),
    ProductModel(
      id: '2',
      name: 'Laptop',
      category: 'Electronics',
      imageUrl: 'https://images.unsplash.com/photo-1541807084-5c52b6b02131',
      originalPrice: 150.00,
      discountedPrice: 88.00,
      discountPercentage: 41,
      isFavorite: true,
    ),
  ];

  List<ProductModel> get wishlistItems => _wishlistItems;

  // Method untuk menghapus item dari wishlist
  void removeItem(String productId) {
    _wishlistItems.removeWhere((item) => item.id == productId);
    notifyListeners();
  }

  // Method untuk menambahkan semua item ke keranjang (simulasi)
  void addAllToCart() {
    // TODO: Implementasi logika untuk menambahkan semua item ke CartController
    // Anda bisa memanggil method dari CartController di sini.
    // Misalnya: CartController().addItems(_wishlistItems);

    _wishlistItems.clear(); // Hapus item dari wishlist setelah ditambahkan ke cart
    notifyListeners();
  }
}