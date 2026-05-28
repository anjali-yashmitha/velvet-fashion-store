import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../core/constants/colors.dart';
import '../../shared/widgets/custom_text_field.dart';
import '../../shared/widgets/custom_app_bar.dart';
import '../../shared/providers/cart_provider.dart';
import '../../services/database_service.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  int _deliveryMethod = 1; // 1 = Standard, 2 = Express
  bool _isLoading = false;

  Future<void> _processOrder() async {
    // 1. Basic validation
    if (_nameController.text.isEmpty || _addressController.text.isEmpty || _cityController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all delivery details')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // 2. Gather all the data we need
      final cartProvider = context.read<CartProvider>();
      final currentUser = FirebaseAuth.instance.currentUser;
      
      // Convert cart items into a format suitable for the database
      final orderItems = cartProvider.items.values.map((cartItem) {
        return {
          'productId': cartItem.product.id,
          'productName': cartItem.product.name,
          'price': cartItem.product.price,
          'quantity': cartItem.quantity,
        };
      }).toList();

      // 3. Create the final order bundle
      final orderData = {
        'userId': currentUser?.uid ?? 'unknown',
        'customerName': _nameController.text.trim(),
        'address': _addressController.text.trim(),
        'city': _cityController.text.trim(),
        'deliveryMethod': _deliveryMethod == 1 ? 'Standard' : 'Express',
        'totalAmount': cartProvider.totalAmount,
        'items': orderItems,
        'orderDate': DateTime.now().toIso8601String(),
        'status': 'Processing', // Good for order tracking later!
      };

      // 4. Send to Firestore
      await DatabaseService().placeOrder(orderData);

      // 5. Empty the shopping cart
      cartProvider.clearCart();

      // 6. Show success and go home
      if (mounted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => AlertDialog(
            title: const Text('Order Placed Successfully! 🎉'),
            content: const Text('Your fashion items will be on their way soon.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Close dialog
                  context.go('/home'); // Go to home screen
                },
                child: const Text('OK'),
              )
            ],
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to place order: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Checkout', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            const Text('Delivery Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            CustomTextField(hintText: 'Full Name', controller: _nameController),
            const SizedBox(height: 16),
            CustomTextField(hintText: 'Address Line 1', controller: _addressController),
            const SizedBox(height: 16),
            CustomTextField(hintText: 'City', controller: _cityController),
            const SizedBox(height: 24),
            const Text('Delivery Method', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ListTile(
              title: const Text('Standard Delivery (3-5 days)'),
              leading: Icon(
                _deliveryMethod == 1 ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                color: _deliveryMethod == 1 ? AppColors.primaryPink : Colors.grey,
              ),
              onTap: () => setState(() => _deliveryMethod = 1),
            ),
            ListTile(
              title: const Text('Express Delivery (1-2 days)'),
              leading: Icon(
                _deliveryMethod == 2 ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                color: _deliveryMethod == 2 ? AppColors.primaryPink : Colors.grey,
              ),
              onTap: () => setState(() => _deliveryMethod = 2),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: _isLoading 
                ? const Center(child: CircularProgressIndicator(color: AppColors.primaryPink))
                : ElevatedButton(
                    onPressed: _processOrder,
                    child: const Text('Place Order'),
                  ),
            )
          ],
        ),
      ),
    );
  }
}
