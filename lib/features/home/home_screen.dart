import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../shared/dummy_data/dummy_data.dart';
import '../../shared/widgets/product_card.dart';
import '../../shared/widgets/velvet_fashion_logo.dart';
import '../../core/constants/colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Row(
                children: [
                  _buildTopChip('Trending', true),
                  const SizedBox(width: 8),
                  _buildTopChip('Most Purchased', false),
                  const SizedBox(width: 8),
                  _buildTopChip('40% off', false),
                  const SizedBox(width: 8),
                  _buildTopChip('Today\'s Deal', false),
                ],
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Stack(
                  children: [
                    Image.asset('assets/images/floral_dress.png', height: 400, width: double.infinity, fit: BoxFit.cover),
                    Positioned(
                      top: 16,
                      right: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: AppColors.error, borderRadius: BorderRadius.circular(20)),
                        child: const Text('20% off', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const Positioned(
                      bottom: 24,
                      left: 16,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Floral Party Dress', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                          Text('Flat 40% off on all the dress', style: TextStyle(color: Colors.white, fontSize: 14)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text('Popular Categories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCategoryCircle(Icons.shopping_bag, const Color(0xFFDFB9AD)),
                _buildCategoryCircle(Icons.checkroom, const Color(0xFFEBE0A3)),
                _buildCategoryCircle(Icons.dry_cleaning, const Color(0xFFB8B8E8)),
                _buildCategoryCircle(Icons.layers, const Color(0xFFC2DBC0)),
              ],
            ),
            
            const SizedBox(height: 24),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Recommended for you', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  GestureDetector(
                    onTap: () => context.push('/shop'),
                    child: const Text('See All', style: TextStyle(color: AppColors.primaryPink, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.60,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: 4,
                itemBuilder: (context, index) {
                  final product = DummyData.products[index];
                  return ProductCard(
                    product: product,
                    onTap: () => context.push('/product/${product.id}'),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.headerMauve,
      title: const VelvetFashionLogo(scale: 0.4),
      actions: [
        IconButton(icon: const Icon(Icons.notifications, color: Colors.black, size: 30), onPressed: () {}),
        Container(
          margin: const EdgeInsets.only(right: 16),
          decoration: const BoxDecoration(color: Color(0xFFE5B5B5), shape: BoxShape.circle),
          child: IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.black, size: 28),
            onPressed: () => context.push('/cart'),
          ),
        ),
      ],
    );
  }

  Widget _buildTopChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFCC4242) : Colors.transparent,
        border: Border.all(color: isSelected ? const Color(0xFFCC4242) : AppColors.textLight),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : AppColors.textDark,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }

  Widget _buildCategoryCircle(IconData icon, Color bgColor) {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
      child: Icon(icon, size: 30, color: AppColors.primaryPink),
    );
  }
}
