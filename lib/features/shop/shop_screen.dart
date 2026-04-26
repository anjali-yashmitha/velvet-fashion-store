import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../shared/dummy_data/dummy_data.dart';
import '../../shared/widgets/product_card.dart';
import '../../shared/widgets/category_chip.dart';
import '../../shared/widgets/velvet_fashion_logo.dart';
import '../../core/constants/colors.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  int _selectedTabIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Shop', style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 32)),
                const Icon(Icons.search, size: 32),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                CategoryChip(label: 'All', isSelected: _selectedTabIndex == 0, onTap: () => setState(() => _selectedTabIndex = 0)),
                const SizedBox(width: 8),
                CategoryChip(label: 'Frocks', isSelected: _selectedTabIndex == 1, onTap: () => setState(() => _selectedTabIndex = 1)),
                const SizedBox(width: 8),
                CategoryChip(label: 'Blouse', isSelected: _selectedTabIndex == 2, onTap: () => setState(() => _selectedTabIndex = 2)),
                const SizedBox(width: 8),
                CategoryChip(label: 'T-Shirts', isSelected: _selectedTabIndex == 3, onTap: () => setState(() => _selectedTabIndex = 3)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.55,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: DummyData.products.length,
                itemBuilder: (context, index) {
                  final product = DummyData.products[index];
                  return ProductCard(
                    product: product,
                    onTap: () => context.push('/product/${product.id}'),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
