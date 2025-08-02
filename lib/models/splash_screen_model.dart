// lib/models/splash_screen_model.dart

class SplashScreenModel {
  // In a typical splash screen, there might not be much "data" to model.
  // However, if you had dynamic content or configurations for the splash screen,
  // they would go here.
  final String appName;
  final String appVersion;

  SplashScreenModel({
    this.appName = 'BanNu',
    this.appVersion = '1.0.0',
  });
}