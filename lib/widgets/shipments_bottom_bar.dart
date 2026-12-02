import 'package:flutter/material.dart';
import '../screens/add_shipment.dart';
import '../screens/dashboard_screen.dart';
import '../screens/qr_screen.dart';

/// Home / Add / Scan bar shared by the incoming and outgoing screens.
class ShipmentsBottomBar extends StatelessWidget {
  const ShipmentsBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: 0,
      backgroundColor: Colors.white,
      // Same color for both states: there is no "selected" tab here.
      selectedItemColor: Colors.black,
      unselectedItemColor: Colors.black,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      onTap: (index) {
        switch (index) {
          case 0:
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const DashboardScreen()),
            );
          case 1:
            // Pushed so the back arrow returns to the list.
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const AddShipmentScreen()),
            );
          case 2:
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const QRScreen()),
            );
        }
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
          tooltip: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.add_box_rounded),
          label: 'Add',
          tooltip: 'Add shipment',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.qr_code_scanner),
          label: 'Scan',
          tooltip: 'Scan',
        ),
      ],
    );
  }
}
