// lib/models/product_model.dart

class ProductModel {
  final String id;
  final String name;
  final String category;
  final String imageUrl;
  final double originalPrice;
  final double discountedPrice;
  final int discountPercentage;
  final bool isFavorite; // Untuk tombol hati (wishlist)

  ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.imageUrl,
    required this.originalPrice,
    required this.discountedPrice,
    required this.discountPercentage,
    this.isFavorite = false, // Default tidak favorit
  });

  // Contoh factory constructor untuk parsing dari JSON (placeholder)
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      imageUrl: json['imageUrl'],
      originalPrice: json['originalPrice'].toDouble(),
      discountedPrice: json['discountedPrice'].toDouble(),
      discountPercentage: json['discountPercentage'],
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  // Method untuk mengubah status favorit
  ProductModel copyWith({bool? isFavorite}) {
    return ProductModel(
      id: id,
      name: name,
      category: category,
      imageUrl: imageUrl,
      originalPrice: originalPrice,
      discountedPrice: discountedPrice,
      discountPercentage: discountPercentage,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}