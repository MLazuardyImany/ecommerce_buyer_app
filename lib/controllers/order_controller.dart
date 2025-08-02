// lib/controllers/order_controller.dart

import 'package:flutter/material.dart';
import 'package:buyer_app/models/order_model.dart';

class OrderController extends ChangeNotifier {
  // Data dummy untuk semua pesanan
  List<OrderModel> _allOrders = [
    OrderModel(
      orderId: '#1234',
      status: 'active',
      imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff',
      totalItems: 2,
      totalAmount: 299.99,
      statusDescription: 'Your order is currently being processed.',
    ),
    OrderModel(
      orderId: '#1235',
      status: 'active',
      imageUrl: 'https://images.unsplash.com/photo-1600185365483-26cb858da395',
      totalItems: 1,
      totalAmount: 99.00,
      statusDescription: 'Your order is on its way.',
    ),
    OrderModel(
      orderId: '#1236',
      status: 'completed',
      imageUrl: 'https://images.unsplash.com/photo-1541807084-5c52b6b02131',
      totalItems: 3,
      totalAmount: 550.50,
      statusDescription: 'Your order has been delivered successfully.',
    ),
    OrderModel(
      orderId: '#1237',
      status: 'cancelled',
      imageUrl: 'https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a',
      totalItems: 1,
      totalAmount: 129.00,
      statusDescription: 'Your order has been cancelled.',
    ),
  ];

  String _selectedStatus = 'active';

  List<OrderModel> get filteredOrders {
    if (_selectedStatus == 'all') {
      return _allOrders;
    }
    return _allOrders.where((order) => order.status == _selectedStatus).toList();
  }

  String get selectedStatus => _selectedStatus;

  void selectStatus(String status) {
    _selectedStatus = status;
    notifyListeners();
  }
}
