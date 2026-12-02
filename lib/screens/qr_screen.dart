import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_navbar.dart';
import '../widgets/screen_header.dart';

class QRScreen extends StatelessWidget {
  const QRScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 20),
              child: ScreenHeader(title: 'QR Scan'),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                color: AppColors.panel,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Image.asset(
                        'assets/images/qr_scanner_icon.png',
                        width: 300,
                        height: 300,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 32),
                    InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('QR upload is coming soon.'),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              'assets/images/upload_icon.png',
                              width: 30,
                              height: 30,
                              color: AppColors.lime,
                            ),
                            const SizedBox(width: 15),
                            const Text(
                              'Upload QR',
                              style: TextStyle(
                                color: AppColors.lime,
                                fontSize: 25,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomNavBar(selectedIndex: 2),
    );
  }
}
