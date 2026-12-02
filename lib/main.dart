import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/logo_page.dart';
import 'theme/app_colors.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Divano',
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        textTheme: GoogleFonts.afacadTextTheme(),
        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: AppColors.green,
          selectionHandleColor: AppColors.green,
        ),
      ),
      home: const LogoPage(),
    );
  }
}
