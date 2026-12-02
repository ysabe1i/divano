import 'package:flutter/material.dart';
import '../widgets/custom_navbar.dart';
import '../widgets/screen_header.dart';
import 'incoming_package.dart';
import 'inventory_screen.dart';
import 'outgoing_package.dart';
import 'transactions_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  // Card colors
  static const weeklyReportColor = Color(0xFFD8FF76);
  static const incomingColor = Color(0xFFC8A0FF);
  static const outgoingColor = Color(0xFFF197E1);
  static const transactionsColor = Color(0xFFFDDE66);
  static const inventoryColor = Color(0xFF95DBFA);

  static const reportTextColor = Color(0xFF4F6F00);

  static const weeklyReportContentStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: reportTextColor,
  );

  // Placeholder numbers until real data is wired in.
  static const weeklyStats = [
    ('Total Deliveries Completed', '3'),
    ('Pending Deliveries', '3'),
    ('Returned/Failed Deliveries', '0'),
    ('Inventory Updates', '3'),
  ];

  Widget _weeklyReport() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: weeklyReportColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.star, color: reportTextColor),
              SizedBox(width: 6),
              Flexible(
                child: Text(
                  'Weekly Report',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: reportTextColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (final (label, value) in weeklyStats)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Row(
                children: [
                  Expanded(
                    child: Text('$label:', style: weeklyReportContentStyle),
                  ),
                  Text(value, style: weeklyReportContentStyle),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _menuCard({
    required String asset,
    required String label,
    required Color bgColor,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return Material(
      color: bgColor,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(asset, height: 28, width: 28),
              const Spacer(),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _replaceWith(BuildContext context, Widget page) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 40, 18, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ScreenHeader(title: 'Dashboard'),
              const SizedBox(height: 20),
              _weeklyReport(),
              const SizedBox(height: 20),
              GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _menuCard(
                    asset: 'assets/images/incoming_dash_icon.png',
                    label: 'Incoming',
                    bgColor: incomingColor,
                    textColor: const Color(0xFF593190),
                    onTap: () => _replaceWith(context, const IncomingPackage()),
                  ),
                  _menuCard(
                    asset: 'assets/images/outgoing_dash_icon.png',
                    label: 'Outgoing',
                    bgColor: outgoingColor,
                    textColor: const Color(0xFF9B0E82),
                    onTap: () => _replaceWith(context, const OutgoingPackage()),
                  ),
                  _menuCard(
                    asset: 'assets/images/transactions_dash_icon.png',
                    label: 'Transactions',
                    bgColor: transactionsColor,
                    textColor: const Color(0xFF90760F),
                    // Pushed (not replaced) so its back button returns here.
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const TransactionsScreen(),
                      ),
                    ),
                  ),
                  _menuCard(
                    asset: 'assets/images/inventory_dash_icon.png',
                    label: 'Inventory',
                    bgColor: inventoryColor,
                    textColor: const Color(0xFF045A81),
                    onTap: () => _replaceWith(context, const InventoryScreen()),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomNavBar(selectedIndex: 0),
    );
  }
}
