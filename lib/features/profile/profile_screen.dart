import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/colors.dart';
import '../../shared/widgets/custom_app_bar.dart';
import '../../services/database_service.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: const CustomAppBar(),
      body: user == null
          ? const Center(child: Text('Please log in to see your profile.'))
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. User Header Section
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24.0),
                  color: AppColors.backgroundBeige,
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 40,
                        backgroundColor: AppColors.primaryPink,
                        child: Icon(Icons.person, size: 40, color: Colors.white),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        user.email ?? 'Shopper',
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      TextButton.icon(
                        onPressed: () async {
                          await FirebaseAuth.instance.signOut();
                          if (context.mounted) context.go('/login');
                        },
                        icon: const Icon(Icons.logout, color: Colors.black54),
                        label: const Text('Log Out', style: TextStyle(color: Colors.black54)),
                      )
                    ],
                  ),
                ),
                
                // 2. Order History Title
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text('My Orders', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                ),

                // 3. Order History List (Fetched from Cloud)
                Expanded(
                  child: FutureBuilder<List<Map<String, dynamic>>>(
                    future: DatabaseService().getUserOrders(user.uid),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator(color: AppColors.primaryPink));
                      }

                      if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
                        return const Center(child: Text('You have no past orders.'));
                      }

                      final orders = snapshot.data!;

                      return ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        itemCount: orders.length,
                        itemBuilder: (context, index) {
                          final order = orders[index];
                          // Format the date string a bit cleaner
                          final dateStr = order['orderDate'] != null 
                              ? DateTime.parse(order['orderDate']).toString().substring(0, 10) 
                              : 'Unknown Date';

                          return Card(
                            margin: const EdgeInsets.only(bottom: 16),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text('Order #...${order['orderId'].toString().substring(order['orderId'].toString().length - 6)}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                      Text(dateStr, style: const TextStyle(color: Colors.grey)),
                                    ],
                                  ),
                                  const Divider(),
                                  Text('Deliver to: ${order['customerName']}'),
                                  const SizedBox(height: 8),
                                  Text('Status: ${order['status']}', style: const TextStyle(color: AppColors.primaryPink, fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 8),
                                  Text('Total: \$${order['totalAmount']}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
