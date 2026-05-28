import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../core/constants/colors.dart';
import '../../services/database_service.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order History', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      body: user == null
          ? const Center(child: Text('Please log in.'))
          : FutureBuilder<List<Map<String, dynamic>>>(
              // This is the database function we wrote earlier!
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
                  padding: const EdgeInsets.all(16.0),
                  itemCount: orders.length,
                  itemBuilder: (context, index) {
                    final order = orders[index];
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
                                // Show a clean, shortened order ID
                                Text('Order #${order['orderId'].toString().substring(0, 6).toUpperCase()}', 
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                Text(dateStr, style: const TextStyle(color: Colors.grey)),
                              ],
                            ),
                            const Divider(),
                            Text('Deliver to: ${order['customerName']}'),
                            const SizedBox(height: 8),
                            Text('Status: ${order['status']}', style: const TextStyle(color: AppColors.primaryPink, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            Text('Total: \$${order['totalAmount']}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
