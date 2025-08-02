// lib/models/notification_model.dart

import 'package:flutter/material.dart';

class NotificationModel {
  final IconData icon;
  final String title;
  final String description;
  final String time;
  final Color backgroundColor;
  bool isRead;

  NotificationModel({
    required this.icon,
    required this.title,
    required this.description,
    required this.time,
    required this.backgroundColor,
    this.isRead = false,
  });
}