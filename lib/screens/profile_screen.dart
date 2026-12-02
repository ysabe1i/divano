import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_navbar.dart';
import '../widgets/green_text_field.dart';
import '../widgets/screen_header.dart';
import 'welcome_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _logout() {
    // Clear the whole stack so Back can't return to a signed-in screen.
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const WelcomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 40, 18, 24),
          child: Column(
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: ScreenHeader(title: 'Profile'),
              ),
              const SizedBox(height: 20),
              Image.asset(
                'assets/images/profile_avatar.png',
                width: 120,
                height: 170,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 40),
              GreenTextField(
                label: 'Username',
                controller: _usernameController,
                showEditIcon: true,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 20),
              GreenTextField(
                label: 'Password',
                controller: _passwordController,
                showEditIcon: true,
                isPassword: true,
              ),
              const SizedBox(height: 80),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: _logout,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: const Text(
                    'Logout',
                    style: TextStyle(fontSize: 18, color: Colors.black),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomNavBar(selectedIndex: 4),
    );
  }
}
