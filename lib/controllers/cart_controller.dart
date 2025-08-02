// lib/controllers/cart_controller.dart

import 'package:flutter/material.dart';
import 'package:buyer_app/models/cart_model.dart';

class CartController extends ChangeNotifier {
  // Data item di keranjang (kita buat data dummy untuk contoh)
  List<CartItem> _cartItems = [
    CartItem(
      id: '1',
      name: 'Shoes',
      imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff',
      price: 69.0,
      quantity: 1,
    ),
    CartItem(
      id: '2',
      name: 'Laptop',
      imageUrl: 'https://images.unsplash.com/photo-1541807084-5c52b6b02131',
      price: 88.0,
      quantity: 1,
    ),
    CartItem(
      id: '3',
      name: 'Jordan Shoes',
      imageUrl: 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a',
      price: 129.0,
      quantity: 1,
    ),
    CartItem(
      id: '4',
      name: 'Puma Shoes',
      imageUrl: 'https://images.unsplash.com/photo-1600185365483-26cb858da395',
      price: 99.0,
      quantity: 1,
    ),
  ];

  List<CartItem> get cartItems => _cartItems;

  // Method untuk menghitung total harga semua item di keranjang
  double get totalAmount {
    return _cartItems.fold(0.0, (sum, item) => sum + item.subtotal);
  }

  // Method untuk menambah kuantitas item
  void incrementQuantity(String itemId) {
    final item = _cartItems.firstWhere((i) => i.id == itemId);
    item.quantity++;
    notifyListeners();
  }

  // Method untuk mengurangi kuantitas item
  void decrementQuantity(String itemId) {
    final item = _cartItems.firstWhere((i) => i.id == itemId);
    if (item.quantity > 1) {
      item.quantity--;
      notifyListeners();
    }
  }

  // Method untuk menghapus item dari keranjang
  void removeItem(String itemId) {
    _cartItems.removeWhere((i) => i.id == itemId);
    notifyListeners();
  }

  // TODO: Tambahkan method untuk menambahkan item baru ke keranjang
  void addItemToCart(CartItem newItem) {
    // Implementasi logika untuk menambah item baru
    _cartItems.add(newItem);
    notifyListeners();
  }
}