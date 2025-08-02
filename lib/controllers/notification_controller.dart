// lib/controllers/notification_controller.dart

import 'package:flutter/material.dart';
import 'package:buyer_app/models/notification_model.dart';

class NotificationController extends ChangeNotifier {
  // Data notifikasi (kita buat data dummy untuk contoh)
  List<NotificationModel> _notifications = [
    NotificationModel(
      icon: Icons.shopping_bag_outlined,
      title: 'Order Confirmed!',
      description: 'Your order #12345 has been confirmed and is being processed.',
      time: '2 minutes ago',
      backgroundColor: Colors.red.withOpacity(0.1),
    ),
    NotificationModel(
      icon: Icons.local_offer_outlined,
      title: 'Special Offer!',
      description: 'Get 20% off on all shoes this weekend!',
      time: '1 hour ago',
      backgroundColor: Colors.orange.withOpacity(0.1),
    ),
    NotificationModel(
      icon: Icons.local_shipping_outlined,
      title: 'Out for Delivery',
      description: 'Your order #12344 is out for delivery.',
      time: '3 hours ago',
      backgroundColor: Colors.green.withOpacity(0.1),
    ),
    NotificationModel(
      icon: Icons.credit_card_outlined,
      title: 'Payment Successful',
      description: 'Payment for order #12345 was successful.',
      time: '5 hours ago',
      backgroundColor: Colors.pink.withOpacity(0.1),
    ),
  ];

  List<NotificationModel> get notifications => _notifications;

  // Method untuk menandai semua notifikasi sebagai sudah dibaca
  void markAllAsRead() {
    for (var notif in _notifications) {
      notif.isRead = true;
    }
    notifyListeners(); // Beri tahu UI bahwa data telah berubah
  }

  // TODO: Tambahkan method untuk mengambil data notifikasi dari API
  Future<void> fetchNotifications() async {
    // Simulasi loading data dari API
    await Future.delayed(const Duration(seconds: 2));
    // Data dummy di atas bisa diganti dengan data dari API di sini
    // _notifications = await apiService.getNotifications();
    notifyListeners();
  }
}