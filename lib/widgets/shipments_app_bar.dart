import 'package:flutter/material.dart';
import '../screens/dashboard_screen.dart';
import '../screens/incoming_package.dart';
import '../screens/outgoing_package.dart';

/// App bar with the Incoming / Outgoing switch shared by both shipment screens.
class ShipmentsAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isIncoming;

  const ShipmentsAppBar({super.key, required this.isIncoming});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  Widget _tab(
    BuildContext context,
    String label,
    bool selected,
    Widget Function() page,
  ) {
    return Flexible(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        // Tapping the tab you're already on does nothing.
        onTap: selected
            ? null
            : () => Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => page()),
              ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 18,
            color: selected ? Colors.black : Colors.grey,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      leading: IconButton(
        tooltip: 'Back to dashboard',
        icon: const Icon(Icons.arrow_back),
        onPressed: () => Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const DashboardScreen()),
        ),
      ),
      title: Row(
        children: [
          _tab(
            context,
            'Incoming Shipments',
            isIncoming,
            () => const IncomingPackage(),
          ),
          const SizedBox(width: 16),
          _tab(
            context,
            'Outgoing Shipments',
            !isIncoming,
            () => const OutgoingPackage(),
          ),
        ],
      ),
    );
  }
}
