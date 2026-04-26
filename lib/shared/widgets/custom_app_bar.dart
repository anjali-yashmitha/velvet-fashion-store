import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.headerMauve,
      elevation: 0,
      toolbarHeight: 80, 
      systemOverlayStyle: SystemUiOverlayStyle.dark, 
      titleSpacing: 16,
      // Prevents Flutter from automatically adding a back arrow in the header
      // (Your Figma shows back arrows placed below the header on inner screens)
      automaticallyImplyLeading: false, 
      
      // The Logo
      title: Image.asset(
        'assets/images/logo.png', 
        height: 70, 
        fit: BoxFit.contain,
        alignment: Alignment.centerLeft,
      ), 
      
      actions: [
        // Notification Bell
        Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: IconButton(
            icon: const Icon(Icons.notifications, color: Colors.black, size: 34),
            onPressed: () {},
            splashRadius: 24,
          ),
        ),
        
        // Shopping Cart
        Container(
          margin: const EdgeInsets.only(right: 16, left: 4),
          decoration: const BoxDecoration(
            color: Color(0xFFEAA5A2), 
            shape: BoxShape.circle,
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(50),
              onTap: () => context.push('/cart'),
              child: const Padding(
                padding: EdgeInsets.all(12.0), 
                child: Icon(
                  Icons.shopping_cart, 
                  color: Colors.black, 
                  size: 28, 
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Required for custom AppBars so Flutter knows how tall it should be
  @override
  Size get preferredSize => const Size.fromHeight(80.0);
}
