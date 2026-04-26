import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/colors.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/primary_button.dart';
import 'widgets/header_curve_clipper.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundBeige,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top Header Curve with Logo
            ClipPath(
              clipper: HeaderCurveClipper(),
              child: Container(
                height: 320, // Slightly increased to fit the stacked text nicely
                width: double.infinity,
                color: AppColors.headerMauve,
                child: SafeArea(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 20.0, bottom: 40.0),
                      child: Image.asset(
                        'assets/images/logo.png',
                        height: 160, // Provides enough height for the tall illustration
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            
            // Main Form Content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  
                  // Login Title
                  Text(
                    'Login',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          fontSize: 42,
                          fontWeight: FontWeight.w900,
                          color: Colors.black,
                        ),
                  ),
                  const SizedBox(height: 8),
                  
                  // Sign Up Link Row
                  Row(
                    children: [
                      Text(
                        'Don\'t have an account ? ',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 16),
                      ),
                      GestureDetector(
                        onTap: () => context.go('/register'),
                        child: Text(
                          'Sign Up',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: AppColors.primaryPink,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  
                  // Phone Number Field with Vertical Divider
                  CustomTextField(
                    hintText: '',
                    prefixIcon: IntrinsicHeight(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(width: 20),
                          const Text(
                            '+94',
                            style: TextStyle(
                              fontWeight: FontWeight.bold, 
                              fontSize: 16, 
                              color: Colors.black
                            ),
                          ),
                          const SizedBox(width: 8),
                          const VerticalDivider(
                            color: Colors.grey,
                            thickness: 1,
                            indent: 12,
                            endIndent: 12,
                          ),
                          const SizedBox(width: 8),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Password Field
                  const CustomTextField(
                    hintText: 'Password',
                    obscureText: true,
                    prefixIcon: Icon(Icons.lock, color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  
                  // Forgot Password
                  const Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: AppColors.primaryPink,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8), // Adjusted spacing to match the layout flow
                  
                  // Login Button
                  Align(
                    alignment: Alignment.centerRight,
                    child: SizedBox(
                      width: 140, // Defines the pill width seen in Figma
                      height: 50,
                      child: PrimaryButton(
                        text: 'Login',
                        onPressed: () => context.go('/home'),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 40),
                  
                  // Social Login Icons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.facebook, size: 38, color: Colors.black),
                      const SizedBox(width: 24),
                      // Since Material doesn't have a standard 'G' icon, text works perfectly
                      const Text(
                        'G',
                        style: TextStyle(
                          fontSize: 34, 
                          fontWeight: FontWeight.bold, 
                          color: Colors.black
                        ),
                      ),
                      const SizedBox(width: 24),
                      // Stand-in for Instagram
                      const Icon(Icons.camera_alt_outlined, size: 36, color: Colors.black), 
                    ],
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
