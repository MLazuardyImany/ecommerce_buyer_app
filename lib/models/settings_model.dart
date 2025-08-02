// lib/models/settings_model.dart

class SettingsModel {
  bool isDarkModeEnabled;
  bool isPushNotificationsEnabled;
  bool isEmailNotificationsEnabled;

  SettingsModel({
    this.isDarkModeEnabled = false,
    this.isPushNotificationsEnabled = true, // Default aktif
    this.isEmailNotificationsEnabled = false,
  });

  // Metode untuk membuat salinan model (opsional tapi bagus untuk immutability)
  SettingsModel copyWith({
    bool? isDarkModeEnabled,
    bool? isPushNotificationsEnabled,
    bool? isEmailNotificationsEnabled,
  }) {
    return SettingsModel(
      isDarkModeEnabled: isDarkModeEnabled ?? this.isDarkModeEnabled,
      isPushNotificationsEnabled: isPushNotificationsEnabled ?? this.isPushNotificationsEnabled,
      isEmailNotificationsEnabled: isEmailNotificationsEnabled ?? this.isEmailNotificationsEnabled,
    );
  }
}