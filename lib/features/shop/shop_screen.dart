import 'package:go_router/go_router.dart';
import '../../shared/dummy_data/models.dart';
import '../../services/database_service.dart';
import '../../shared/widgets/product_card.dart';
import '../../shared/widgets/category_chip.dart';
import '../../shared/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  int _selectedTabIndex = 1;
  late Future<List<Product>> _productsFuture;

  @override
  void initState() {
    super.initState();
    _productsFuture = DatabaseService().getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Shop',
                  style: Theme.of(
                    context,
                  ).textTheme.displayLarge?.copyWith(fontSize: 32),
                ),
                const Icon(Icons.search, size: 32),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                CategoryChip(
                  label: 'All',
                  isSelected: _selectedTabIndex == 0,
                  onTap: () => setState(() => _selectedTabIndex = 0),
                ),
                const SizedBox(width: 8),
                CategoryChip(
                  label: 'Frocks',
                  isSelected: _selectedTabIndex == 1,
                  onTap: () => setState(() => _selectedTabIndex = 1),
                ),
                const SizedBox(width: 8),
                CategoryChip(
                  label: 'Blouse',
                  isSelected: _selectedTabIndex == 2,
                  onTap: () => setState(() => _selectedTabIndex = 2),
                ),
                const SizedBox(width: 8),
                CategoryChip(
                  label: 'T-Shirts',
                  isSelected: _selectedTabIndex == 3,
                  onTap: () => setState(() => _selectedTabIndex = 3),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: FutureBuilder<List<Product>>(
                future: _productsFuture,
                builder: (context, snapshot) {
                  // 1. Show loading spinner
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  
                  // 2. Handle errors or empty database
                  if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text('No products available.'));
                  }

                  // 1. Grab all products from the database
                  final allProducts = snapshot.data!;
                  List<Product> displayProducts = [];
                  
                  // 2. Filter based on the selected tab
                  if (_selectedTabIndex == 0) {
                    // For the "All" tab: Create a copy, shuffle it randomly, and take exactly 4 items
                    List<Product> shuffledList = List.from(allProducts);
                    shuffledList.shuffle();
                    displayProducts = shuffledList.take(4).toList();
                    
                  } else if (_selectedTabIndex == 1) {
                    displayProducts = allProducts.where((p) => p.category == 'Frocks').toList();
                  } else if (_selectedTabIndex == 2) {
                    displayProducts = allProducts.where((p) => p.category == 'Blouse').toList();
                  } else if (_selectedTabIndex == 3) {
                    displayProducts = allProducts.where((p) => p.category == 'T-Shirts').toList();
                  }

                  if (displayProducts.isEmpty) {
                     return const Center(child: Text('No items in this category yet!'));
                  }

                  // 4. Build the grid with the filtered cloud data
                  return GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.55,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: displayProducts.length,
                    itemBuilder: (context, index) {
                      final product = displayProducts[index];
                      return ProductCard(
                        product: product,
                        onTap: () => context.push('/product/${product.id}'),
                      );
                    },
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
