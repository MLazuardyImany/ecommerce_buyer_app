// lib/controllers/shopping_controller.dart

import 'package:flutter/material.dart';
import 'package:buyer_app/models/product_model.dart';

class ShoppingController extends ChangeNotifier {
  List<ProductModel> _allProducts = [];
  List<ProductModel> _filteredProducts = [];
  String _selectedCategory = 'All';

  // Getters
  List<ProductModel> get filteredProducts => _filteredProducts;
  String get selectedCategory => _selectedCategory;

  // Hapus constructor yang memanggil loadAllProducts()

  // Method untuk memuat semua produk dan mengembalikan Future
  Future<void> loadAllProducts() async {
    // Simulasi loading dari API
    await Future.delayed(const Duration(seconds: 1));

    // Data produk dummy (kosongi saja gambarnya, sesuai permintaan)
    _allProducts = [
      ProductModel(
        id: '1',
        name: 'Shoes',
        category: 'Men',
        imageUrl: '', // Kosongkan gambar sesuai permintaan
        originalPrice: 189.00,
        discountedPrice: 69.00,
        discountPercentage: 63,
        isFavorite: false,
      ),
      ProductModel(
        id: '2',
        name: 'Laptop',
        category: 'Electronics',
        imageUrl: '',
        originalPrice: 150.00,
        discountedPrice: 88.00,
        discountPercentage: 41,
        isFavorite: false,
      ),
      ProductModel(
        id: '3',
        name: 'Jordan Shoes',
        category: 'Men',
        imageUrl: '',
        originalPrice: 150.00,
        discountedPrice: 129.00,
        discountPercentage: 14,
        isFavorite: false,
      ),
      ProductModel(
        id: '4',
        name: 'Puma Shoes',
        category: 'Women',
        imageUrl: '',
        originalPrice: 130.00,
        discountedPrice: 99.00,
        discountPercentage: 24,
        isFavorite: false,
      ),
      ProductModel(
        id: '5',
        name: 'Another Shoes',
        category: 'Girls',
        imageUrl: '',
        originalPrice: 200.00,
        discountedPrice: 100.00,
        discountPercentage: 50,
        isFavorite: false,
      ),
    ];

    // Setelah dimuat, tampilkan semua produk (filter 'All')
    _filteredProducts = List.from(_allProducts);
    notifyListeners();
  }

  // Method untuk memilih kategori
  void selectCategory(String category) {
    _selectedCategory = category;
    _filterProducts();
  }

  void _filterProducts() {
    if (_selectedCategory == 'All') {
      _filteredProducts = List.from(_allProducts);
    } else {
      _filteredProducts = _allProducts.where((p) => p.category == _selectedCategory).toList();
    }
    notifyListeners();
  }
}