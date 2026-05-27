import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/colors.dart';
import '../../../shared/widgets/custom_text_field.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../services/auth_service.dart';
import 'widgets/header_curve_clipper.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  Future<void> _handleLogin() async {
    setState(() => _isLoading = true);
    try {
      await AuthService().signInWithEmailPassword(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );
      if (mounted) context.go('/home');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Login Failed. Please check your credentials.")));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundBeige,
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
                      padding: const EdgeInsets.only(top: 20.0, bottom: 40.0),
                      child: Image.asset('assets/images/logo.png', height: 160, fit: BoxFit.contain),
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
                  Text('Login', style: Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 42, fontWeight: FontWeight.w900, color: Colors.black)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text('Don\'t have an account ? ', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 16)),
                      GestureDetector(
                        onTap: () => context.go('/register'),
                        child: Text(
                          'Sign Up',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.primaryPink, fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),
                  CustomTextField(
                    hintText: 'Email address',
                    controller: _emailController,
                    prefixIcon: const Icon(Icons.email, color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  CustomTextField(
                    hintText: 'Password',
                    obscureText: true,
                    controller: _passwordController,
                    prefixIcon: const Icon(Icons.lock, color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  const Text('Forgot Password?', style: TextStyle(color: AppColors.primaryPink, fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: SizedBox(
                      width: 140,
                      height: 50,
                      child: _isLoading
                          ? const Center(child: CircularProgressIndicator(color: AppColors.primaryPink))
                          : PrimaryButton(text: 'Login', onPressed: _handleLogin),
                    ),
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
