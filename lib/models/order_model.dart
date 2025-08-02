// lib/models/order_model.dart

class OrderModel {
  final String orderId;
  final String status;
  final String imageUrl;
  final int totalItems;
  final double totalAmount;
  final String statusDescription;

  OrderModel({
    required this.orderId,
    required this.status,
    required this.imageUrl,
    required this.totalItems,
    required this.totalAmount,
    required this.statusDescription,
  });
}