import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/colors.dart';
import '../../shared/dummy_data/dummy_data.dart';
import '../../shared/widgets/custom_app_bar.dart';
import '../../services/auth_service.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            'Profile',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          const CircleAvatar(
            radius: 50,
            backgroundColor: AppColors.textFieldBackground,
            child: Icon(Icons.person, size: 50, color: AppColors.textLight),
          ),
          const SizedBox(height: 16),
          Text(
            DummyData.currentUser.name,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(
            DummyData.currentUser.email,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.textLight),
          ),
          const SizedBox(height: 32),
          const Divider(),
          _buildProfileItem(Icons.shopping_bag_outlined, 'My Orders', () {}),
          _buildProfileItem(Icons.favorite_border, 'Wishlist', () {}),
          _buildProfileItem(
            Icons.location_on_outlined,
            'Shipping Addresses',
            () {},
          ),
          _buildProfileItem(Icons.payment, 'Payment Methods', () {}),
          _buildProfileItem(Icons.settings_outlined, 'Settings', () {}),
          _buildProfileItem(Icons.logout, 'Logout', () async {
            await AuthService().signOut();
            if (context.mounted) context.go('/login');
          }),
        ],
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primaryPink),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
