// lib/views/settings_view.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:buyer_app/controllers/settings_controller.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SettingsController(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          title: const Text(
            'Settings',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          centerTitle: true,
        ),
        body: Consumer<SettingsController>(
          builder: (context, controller, child) {
            return ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                _buildSectionHeader('Appearance'),
                _buildDarkModeSwitch(controller),
                const SizedBox(height: 20),
                _buildSectionHeader('Notifications'),
                _buildPushNotificationSwitch(controller),
                _buildEmailNotificationSwitch(controller),
                const SizedBox(height: 20),
                _buildSectionHeader('Privacy'),
                _buildPrivacyPolicyTile(),
                _buildTermsOfServiceTile(),
                const SizedBox(height: 20),
                _buildSectionHeader('About'),
                _buildAppVersionTile(),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.black,
      ),
    );
  }

  Widget _buildDarkModeSwitch(SettingsController controller) {
    return SwitchListTile(
      title: const Text('Dark Mode'),
      secondary: const Icon(Icons.light_mode),
      value: controller.isDarkModeEnabled,
      onChanged: controller.toggleDarkMode,
    );
  }

  Widget _buildPushNotificationSwitch(SettingsController controller) {
    return SwitchListTile(
      title: const Text('Push Notifications'),
      subtitle: const Text('Receive push notifications about orders and promotions'),
      secondary: const Icon(Icons.notifications),
      value: controller.isPushNotificationsEnabled,
      onChanged: controller.togglePushNotifications,
    );
  }

  Widget _buildEmailNotificationSwitch(SettingsController controller) {
    return SwitchListTile(
      title: const Text('Email Notifications'),
      subtitle: const Text('Receive email updates about your orders'),
      secondary: const Icon(Icons.email),
      value: controller.isEmailNotificationsEnabled,
      onChanged: controller.toggleEmailNotifications,
    );
  }

  Widget _buildPrivacyPolicyTile() {
    return ListTile(
      leading: const Icon(Icons.privacy_tip_outlined),
      title: const Text('Privacy Policy'),
      subtitle: const Text('View our privacy policy'),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        // TODO: Implementasi navigasi ke halaman Privacy Policy
      },
    );
  }

  Widget _buildTermsOfServiceTile() {
    return ListTile(
      leading: const Icon(Icons.description_outlined),
      title: const Text('Terms of Service'),
      subtitle: const Text('Read our terms of service'),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        // TODO: Implementasi navigasi ke halaman Terms of Service
      },
    );
  }

  Widget _buildAppVersionTile() {
    return ListTile(
      leading: const Icon(Icons.info_outline),
      title: const Text('App Version'),
      subtitle: const Text('1.0.0'),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {},
    );
  }
}