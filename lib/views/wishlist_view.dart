// lib/views/wishlist_view.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:buyer_app/controllers/wishlist_controller.dart';
import 'package:buyer_app/models/product_model.dart';
import 'package:buyer_app/views/cart_view.dart'; // Import CartView untuk navigasi

class WishlistView extends StatelessWidget {
  const WishlistView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => WishlistController(),
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: Consumer<WishlistController>(
          builder: (context, controller, child) {
            return Column(
              children: [
                _buildWishlistHeader(context, controller),
                Expanded(
                  child: controller.wishlistItems.isEmpty
                      ? const Center(child: Text('Your wishlist is empty.'))
                      : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    itemCount: controller.wishlistItems.length,
                    itemBuilder: (context, index) {
                      final product = controller.wishlistItems[index];
                      return _buildProductCard(context, controller, product);
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
        onPressed: () => Navigator.of(context).pop(),
      ),
      title: const Text(
        'My Wishlist',
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: const Icon(Icons.search, color: Colors.black),
          onPressed: () {
            // TODO: Implementasi search
          },
        ),
        const SizedBox(width: 10),
      ],
    );
  }

  Widget _buildWishlistHeader(BuildContext context, WishlistController controller) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${controller.wishlistItems.length} Items',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'in your wishlist',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () {
              // Menambahkan semua item ke cart dan menavigasi ke halaman cart
              controller.addAllToCart();
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const CartView(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF28A745),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('Add All to Cart'),
          ),
        ],
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, WishlistController controller, ProductModel product) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Colors.grey[200]!),
      ),
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                product.imageUrl,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.category,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '\$${product.discountedPrice.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Color(0xFF28A745),
                    ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart_outlined, color: Color(0xFF28A745)),
                  onPressed: () {
                    // TODO: Implementasi logika untuk menambah item ini ke keranjang
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  onPressed: () {
                    controller.removeItem(product.id);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}