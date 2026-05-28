import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../../core/constants/colors.dart';
import 'package:go_router/go_router.dart';
import '../dummy_data/models.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback? onTap; // 1. Ensure you have this onTap variable!

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // 2. Wrap your main layout in a GestureDetector
    return GestureDetector(
      onTap: onTap, // 3. This triggers the navigation when the picture is clicked!
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
              child: Image.asset(
                product.imagePath,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            product.name,
            style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                '\$${product.price.toStringAsFixed(0)}',
                style: const TextStyle(
                  color: AppColors.primaryPink,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${product.soldCount} sold',
                style: const TextStyle(
                  color: AppColors.textLight,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 14),
              const SizedBox(width: 4),
              Text(
                '${product.rating} Star',
                style: const TextStyle(
                  color: AppColors.textDark,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 30,
                  child: ElevatedButton(
                    // 1. Change the onPressed function here:
                    onPressed: () {
                      // Save the item to the memory bank
                      context.read<CartProvider>().addItem(product);
                      
                      // Show a tiny popup notification at the bottom
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${product.name} added to cart!'),
                          duration: const Duration(seconds: 1),
                          backgroundColor: AppColors.primaryPink,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFCD9696),
                      foregroundColor: Colors.black,
                      padding: EdgeInsets.zero,
                      textStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                      elevation: 0,
                    ),
                    child: const Text('Add to Cart'),
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: SizedBox(
                  height: 30,
                  child: ElevatedButton(
                    onPressed: () {
                      // 1. Add the item to the memory bank first!
                      context.read<CartProvider>().addItem(product);
                      
                      // 2. Immediately jump to the checkout screen
                      context.push('/checkout');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFA51D1D),
                      padding: EdgeInsets.zero,
                      textStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                      elevation: 0,
                    ),
                    child: const Text('Buy Now'),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      ),
    );
  }
}
