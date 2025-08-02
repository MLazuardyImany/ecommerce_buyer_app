// lib/controllers/settings_controller.dart

import 'package:flutter/material.dart';
import 'package:buyer_app/models/settings_model.dart';

class SettingsController extends ChangeNotifier {
  final SettingsModel _model = SettingsModel();

  bool get isDarkModeEnabled => _model.isDarkModeEnabled;
  bool get isPushNotificationsEnabled => _model.isPushNotificationsEnabled;
  bool get isEmailNotificationsEnabled => _model.isEmailNotificationsEnabled;

  void toggleDarkMode(bool value) {
    _model.isDarkModeEnabled = value;
    notifyListeners();
  }

  void togglePushNotifications(bool value) {
    _model.isPushNotificationsEnabled = value;
    notifyListeners();
  }

  void toggleEmailNotifications(bool value) {
    _model.isEmailNotificationsEnabled = value;
    notifyListeners();
  }
}