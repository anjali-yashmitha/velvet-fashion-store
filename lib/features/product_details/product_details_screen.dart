import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/colors.dart';
import '../../shared/widgets/custom_app_bar.dart';
import '../../shared/dummy_data/models.dart';
import '../../services/database_service.dart';
import '../../shared/providers/cart_provider.dart';

class ProductDetailsScreen extends StatelessWidget {
  final String productId;

  // We require the productId when this screen opens
  const ProductDetailsScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      // Your pinkish background color behind the image
      backgroundColor: const Color(0xFFE5C9C5), 
      
      // We use FutureBuilder to fetch the exact product you clicked from Firestore
      body: FutureBuilder<Product?>(
        future: DatabaseService().getProductById(productId),
        builder: (context, snapshot) {
          // 1. Show loading spinner while fetching data
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          
          // 2. Error handling if product is missing
          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text('Product not found!'));
          }

          // 3. Data arrived! Save it to a variable
          final product = snapshot.data!;

          return Column(
            children: [
              // --- Top Image Section ---
              Expanded(
                child: Image.asset(
                  product.imagePath, // Uses real dynamic image
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
              
              // --- Bottom White Rounded Section ---
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24.0),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Dynamic Title
                    Text(
                      product.name,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'The design suggests a light, flowing fabric, perfect for warm-weather formal or semi-formal events.',
                      style: TextStyle(color: Colors.grey, height: 1.5),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16.0),
                      child: Divider(),
                    ),
                    const Text('Price -', style: TextStyle(color: Colors.grey)),
                    Row(
                      children: [
                        // Dynamic Price
                        Text(
                          '\$${product.price.toStringAsFixed(2)}',
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const Text(' *inclusive of all taxes', style: TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    
                    // AMEX Promo Banner
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.pink.shade50,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Special 20% on all American Express Credit Cards',
                              style: TextStyle(color: Colors.pink.shade300, fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // --- Bottom Buttons connected to Memory Bank ---
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              // Adds REAL product data to the cart
                              context.read<CartProvider>().addItem(product);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('${product.name} added to cart!')),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFD6A4A4), // Muted pink
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                            child: const Text('Add to Cart', style: TextStyle(color: Colors.black)),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              // Adds REAL product data to the cart AND goes to checkout
                              context.read<CartProvider>().addItem(product);
                              context.push('/checkout');
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFA62A2A), // Dark red
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                            child: const Text('Buy Now', style: TextStyle(color: Colors.white)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
