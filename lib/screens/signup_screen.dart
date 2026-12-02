import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/green_text_field.dart';
import 'dashboard_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const DashboardScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Back button top-left
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 0, 0),
                child: InkResponse(
                  onTap: () => Navigator.pop(context),
                  child: Image.asset(
                    'assets/images/back_button.png',
                    width: 60,
                    height: 60,
                  ),
                ),
              ),
            ),

            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          'assets/images/secondary_logo.png',
                          width: 120,
                          height: 120,
                        ),
                        const SizedBox(height: 32),
                        GreenTextField(
                          label: 'Create Username',
                          controller: _usernameController,
                          textInputAction: TextInputAction.next,
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Please choose a username'
                              : null,
                        ),
                        const SizedBox(height: 16),
                        GreenTextField(
                          label: 'Create Password',
                          controller: _passwordController,
                          isPassword: true,
                          textInputAction: TextInputAction.next,
                          validator: (v) => (v == null || v.length < 6)
                              ? 'Use at least 6 characters'
                              : null,
                        ),
                        const SizedBox(height: 16),
                        GreenTextField(
                          label: 'Confirm Password',
                          labelSize: 22,
                          controller: _confirmPasswordController,
                          isPassword: true,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _submit(),
                          validator: (v) => v != _passwordController.text
                              ? 'Passwords do not match'
                              : null,
                        ),
                        const SizedBox(height: 24),
                        TextButton(
                          onPressed: _submit,
                          child: const Text(
                            'Confirm Sign Up',
                            style: TextStyle(
                              color: AppColors.green,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
