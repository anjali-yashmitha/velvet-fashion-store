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
      body: SingleChildScrollView(
        child: Column(
          children: [
            ClipPath(
              clipper: HeaderCurveClipper(),
              child: Container(
                height: 300,
                width: double.infinity,
                color: AppColors.headerMauve,
                child: SafeArea(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Image.asset('assets/images/logo.png'),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  Text(
                    'Login',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 40),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text('Don\'t have an account ? ', style: Theme.of(context).textTheme.bodyLarge),
                      GestureDetector(
                        onTap: () => context.go('/register'),
                        child: Text(
                          'Sign Up',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: AppColors.primaryPink,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  const CustomTextField(
                    hintText: '',
                    prefixIcon: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      child: Text('+94 |', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const CustomTextField(
                    hintText: 'Password',
                    obscureText: true,
                    prefixIcon: Icon(Icons.lock, color: AppColors.textLight),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Forgot Password?',
                    style: TextStyle(color: AppColors.primaryPink, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 24),
                  Align(
                    alignment: Alignment.centerRight,
                    child: PrimaryButton(
                      text: 'Login',
                      onPressed: () => context.go('/home'),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.facebook, size: 40),
                      const SizedBox(width: 20),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(width: 2)),
                        child: const Icon(Icons.g_mobiledata, size: 30),
                      ),
                      const SizedBox(width: 20),
                      const Icon(Icons.camera_alt_outlined, size: 40), // Placeholder for IG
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
