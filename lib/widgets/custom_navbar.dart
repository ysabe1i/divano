import 'package:flutter/material.dart';
import '../screens/dashboard_screen.dart';
import '../screens/incoming_package.dart';
import '../screens/inventory_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/qr_screen.dart';
import '../theme/app_colors.dart';

/// Replaces the current screen with the one for the given tab index.
/// Does nothing if that tab is already showing.
void navigateToTab(BuildContext context, int index, int current) {
  if (index == current) return;

  final Widget page = switch (index) {
    0 => const DashboardScreen(),
    1 => const IncomingPackage(),
    2 => const QRScreen(),
    3 => const InventoryScreen(),
    _ => const ProfileScreen(),
  };

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (_) => page),
  );
}

class CustomNavBar extends StatelessWidget {
  final int selectedIndex;

  const CustomNavBar({super.key, required this.selectedIndex});

  static const _items = [
    ('assets/images/home_icon.png', 'Home', 40.0),
    ('assets/images/logistics_icon.png', 'Logistics', 45.0),
    ('assets/images/qr_icon.png', 'Scan', 60.0),
    ('assets/images/inventory_icon.png', 'Inventory', 37.0),
    ('assets/images/profile_icon.png', 'Profile', 40.0),
  ];

  @override
  Widget build(BuildContext context) {
    final inactive = AppColors.lime.withValues(alpha: 0.45);

    return BottomNavigationBar(
      backgroundColor: AppColors.background,
      selectedItemColor: AppColors.lime,
      unselectedItemColor: inactive,
      currentIndex: selectedIndex,
      showUnselectedLabels: false,
      showSelectedLabels: false,
      type: BottomNavigationBarType.fixed,
      onTap: (i) => navigateToTab(context, i, selectedIndex),
      items: [
        for (var i = 0; i < _items.length; i++)
          BottomNavigationBarItem(
            icon: Image.asset(
              _items[i].$1,
              height: _items[i].$3,
              width: _items[i].$3,
              color: selectedIndex == i ? AppColors.lime : inactive,
            ),
            label: _items[i].$2,
            tooltip: _items[i].$2,
          ),
      ],
    );
  }
}
