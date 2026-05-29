import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../shared/dummy_data/models.dart';
import '../../services/database_service.dart';
import '../../core/constants/colors.dart';
import '../../shared/widgets/custom_app_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Viewport fraction of 0.85 exactly matches the spacing in your Figma file,
  // allowing the side cards to peek in just the right amount.
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.85, initialPage: 0);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundBeige,
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Horizontal Category Chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Row(
                children: [
                  _buildTopChip('Trending', true),
                  const SizedBox(width: 12),
                  _buildTopChip('Most Purchased', false),
                  const SizedBox(width: 12),
                  _buildTopChip('40% off', false),
                  const SizedBox(width: 12),
                  _buildTopChip('Today\'s Deal', false),
                ],
              ),
            ),

            // 2. Main Prominent Carousel (Sharp corners, no shadows)
            SizedBox(
              height: 420,
              child: PageView.builder(
                controller: _pageController,
                itemCount: 4,
                itemBuilder: (context, index) {
                  return _buildCarouselCard(index);
                },
              ),
            ),

            const SizedBox(height: 32),

            // 3. Popular Categories
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Popular Categories',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Exact hex colors extracted from your Figma screenshot
                  _buildCategoryCircle(
                    Icons.shopping_bag,
                    const Color(0xFFE8C9C1),
                    const Color(0xFFD14A28),
                  ),
                  _buildCategoryCircle(
                    Icons.dry_cleaning,
                    const Color(0xFFEBE0A3),
                    const Color(0xFF8B8000),
                  ),
                  _buildCategoryCircle(
                    Icons.checkroom,
                    const Color(0xFFD0CFF4),
                    const Color(0xFF2853C3),
                  ),
                  _buildCategoryCircle(
                    Icons.layers,
                    const Color(0xFFC9DCC8),
                    const Color(0xFF3D8252),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // 4. Recommended For You
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Recommended for you',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 160,
              child: FutureBuilder<List<Product>>(
                future: DatabaseService().getProducts(),
                builder: (context, snapshot) {
                  // 1. Show loading spinner while fetching
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  
                  // 2. Show error or empty state if something goes wrong
                  if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text('No products available right now.'));
                  }

                  // 3. Data arrived successfully! Save it to a variable
                  final realProducts = snapshot.data!;

                  return ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    itemCount: realProducts.length,
                    itemBuilder: (context, index) {
                      final product = realProducts[index];
                      return GestureDetector(
                        onTap: () => context.push('/product/${product.id}'),
                        child: Container(
                          width: 110,
                          margin: const EdgeInsets.only(right: 16),
                          child: ClipRRect(
                            borderRadius: BorderRadius.zero,
                            child: Image.asset(
                              product.imagePath,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildTopChip(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFCC4242) : Colors.transparent,
        border: Border.all(
          color: isSelected ? const Color(0xFFCC4242) : const Color(0xFFBDBDBD),
          width: 1,
        ),
        // Perfect pill shape
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _buildCarouselCard(int index) {
    // 1. Wrap the widget in a GestureDetector
    return GestureDetector(
      onTap: () {
        // Navigate to a specific product ID (hardcoded for the prototype banner)
        context.push('/product/BHCjY7sNH5yNy5HNpFLL');
      },
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 8.0,
        ), // Spacing between carousel items
      // Removed all BoxShadows and BorderRadii to match the flat, sharp design
      decoration: const BoxDecoration(borderRadius: BorderRadius.zero),
      child: ClipRRect(
        borderRadius: BorderRadius.zero,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('assets/images/floral_dress.png', fit: BoxFit.cover),
            // Subtle gradient to ensure the white text pops
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.center,
                  colors: [Colors.black54, Colors.transparent],
                ),
              ),
            ),
            // Discount Badge
            Positioned(
              top: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFCC4242),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  '20% off',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
            // Text Overlay
            const Positioned(
              bottom: 20,
              left: 16,
              right: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Floral Party Dress',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Flat 40% off on all the dress',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }

  Widget _buildCategoryCircle(IconData icon, Color bgColor, Color iconColor) {
    return GestureDetector(
      onTap: () => context.push('/shop'),
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
        child: Icon(icon, size: 34, color: iconColor),
      ),
    );
  }
}
