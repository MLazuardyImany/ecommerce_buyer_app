// lib/views/profile_view.dart

import 'package:flutter/material.dart';
import 'package:buyer_app/controllers/profile_controller.dart';
import 'package:buyer_app/views/settings_view.dart';
import 'package:buyer_app/views/order_view.dart'; // Import OrderView sudah ada

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  final ProfileController _controller = ProfileController();
  late Future<void> _loadProfileFuture;

  @override
  void initState() {
    super.initState();
    _loadProfileFuture = _initializeProfileData();
  }

  Future<void> _initializeProfileData() async {
    await _controller.loadUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _loadProfileFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(title: const Text('My Account')),
            body: Center(child: Text('Error: ${snapshot.error}')),
          );
        } else {
          final user = _controller.currentUser;
          if (user == null) {
            return Scaffold(
              appBar: AppBar(title: const Text('My Account')),
              body: const Center(child: Text('Data pengguna tidak ditemukan.')),
            );
          }
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              title: const Text(
                'My Account',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              centerTitle: true,
              actions: [
                IconButton(
                  icon: const Icon(Icons.settings, color: Colors.black),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const SettingsView(),
                      ),
                    );
                  },
                ),
                const SizedBox(width: 10),
              ],
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 30),
                  CircleAvatar(
                    radius: 60,
                    backgroundColor: Colors.grey[200],
                    backgroundImage: user.profileImageUrl != null
                        ? NetworkImage(user.profileImageUrl!)
                        : null,
                    child: user.profileImageUrl == null
                        ? Icon(Icons.person, size: 60, color: Colors.grey[600])
                        : null,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    user.fullName,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    user.email,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () async {
                        await _controller.navigateToEditProfile(context);
                        setState(() {
                          _loadProfileFuture = _initializeProfileData();
                        });
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF28A745),
                        side: const BorderSide(color: Color(0xFF28A745)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text(
                        'Edit Profile',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  _buildProfileOption(
                    icon: Icons.shopping_bag_outlined,
                    text: 'My Orders',
                    onTap: () {
                      // <--- UBAH KODE DI SINI --->
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => const OrderView(),
                        ),
                      );
                    },
                  ),
                  _buildProfileOption(
                    icon: Icons.location_on_outlined,
                    text: 'Alamat',
                    onTap: () => _controller.onShippingAddressTap(context),
                  ),
                  _buildProfileOption(
                    icon: Icons.help_outline,
                    text: 'Help Center',
                    onTap: () => _controller.onHelpCenterTap(context),
                  ),
                  _buildProfileOption(
                    icon: Icons.logout,
                    text: 'Logout',
                    onTap: () => _controller.onLogoutTap(context),
                    isLogout: true,
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        }
      },
    );
  }

  Widget _buildProfileOption({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    bool isLogout = false,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Icon(icon, color: isLogout ? Colors.red : Colors.black),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 16,
                    color: isLogout ? Colors.red : Colors.black,
                  ),
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 16, color: isLogout ? Colors.red : Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}