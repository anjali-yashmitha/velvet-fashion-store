import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../shared/widgets/custom_text_field.dart';
import 'package:go_router/go_router.dart';
import '../../shared/widgets/custom_app_bar.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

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
            const CustomTextField(hintText: 'Full Name'),
            const SizedBox(height: 16),
            const CustomTextField(hintText: 'Address Line 1'),
            const SizedBox(height: 16),
            const CustomTextField(hintText: 'City'),
            const SizedBox(height: 24),
            const Text('Delivery Method', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            RadioListTile(
              title: const Text('Standard Delivery (3-5 days)'),
              value: 1,
              groupValue: 1,
              onChanged: (val) {},
              activeColor: AppColors.primaryPink,
            ),
            RadioListTile(
              title: const Text('Express Delivery (1-2 days)'),
              value: 2,
              groupValue: 1,
              onChanged: (val) {},
              activeColor: AppColors.primaryPink,
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Order Placed'),
                      content: const Text('Your order has been placed successfully!'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context); // close dialog
                            context.go('/home'); // go back to home
                          },
                          child: const Text('OK'),
                        )
                      ],
                    ),
                  );
                },
                child: const Text('Place Order'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
