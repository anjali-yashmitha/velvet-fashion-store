import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/colors.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/primary_button.dart';
import 'widgets/header_curve_clipper.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ClipPath(
              clipper: HeaderCurveClipper(),
              child: Container(
                height: 320,
                width: double.infinity,
                color: AppColors.headerMauve,
                child: SafeArea(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Image.asset(
                        'assets/images/logo.png',
                        height: 160,
                        fit: BoxFit.contain,
                      ),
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
                    'Create Account',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 36),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text('Already have an account ', style: Theme.of(context).textTheme.bodyLarge),
                      GestureDetector(
                        onTap: () => context.go('/login'),
                        child: Text(
                          'sign in',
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
                    hintText: 'Name:',
                  ),
                  const SizedBox(height: 24),
                  const CustomTextField(
                    hintText: 'Email/Phone:',
                  ),
                  const SizedBox(height: 24),
                  const CustomTextField(
                    hintText: 'Password:',
                    obscureText: true,
                  ),
                  const SizedBox(height: 32),
                  Align(
                    alignment: Alignment.centerRight,
                    child: PrimaryButton(
                      text: 'Sign Up',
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
                      const Icon(Icons.camera_alt_outlined, size: 40),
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
