import 'package:flutter/material.dart';
import '../widgets/filter_buttons.dart';
import '../widgets/shipment_timeline.dart';
import '../widgets/shipments_app_bar.dart';
import '../widgets/shipments_bottom_bar.dart';

/// Entry point used by the dashboard and nav bar.
class IncomingPackage extends StatelessWidget {
  const IncomingPackage({super.key});

  @override
  Widget build(BuildContext context) => const ShipmentsScreen();
}

class ShipmentsScreen extends StatefulWidget {
  const ShipmentsScreen({super.key});

  @override
  State<ShipmentsScreen> createState() => _ShipmentsScreenState();
}

class _ShipmentsScreenState extends State<ShipmentsScreen> {
  static const filters = ['All Orders', 'Pending', 'Scanned'];

  final List<Map<String, dynamic>> allShipments = const [
    {
      'orderNumber': '12345',
      'status': 'Scanned',
      'isScanned': true,
      'isCompleted': true,
    },
    {
      'orderNumber': '67890',
      'status': 'Pending',
      'isScanned': false,
      'isCompleted': false,
    },
    {
      'orderNumber': '54321',
      'status': 'Scanned',
      'isScanned': true,
      'isCompleted': true,
    },
    {
      'orderNumber': '09876',
      'status': 'Pending',
      'isScanned': false,
      'isCompleted': false,
    },
  ];

  String currentFilter = 'All Orders';

  List<Map<String, dynamic>> get filteredShipments {
    switch (currentFilter) {
      case 'Scanned':
        return allShipments.where((s) => s['isScanned'] == true).toList();
      case 'Pending':
        return allShipments.where((s) => s['isScanned'] == false).toList();
      default:
        return allShipments;
    }
  }

  @override
  Widget build(BuildContext context) {
    final shipments = filteredShipments;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const ShipmentsAppBar(isIncoming: true),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(
          children: [
            FilterButtons(
              options: filters,
              selected: currentFilter,
              onSelected: (f) => setState(() => currentFilter = f),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: shipments.isEmpty
                  ? const Center(child: Text('No shipments to show.'))
                  : ListView.separated(
                      padding: const EdgeInsets.only(bottom: 16),
                      itemCount: shipments.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 16),
                      itemBuilder: (context, i) {
                        final s = shipments[i];
                        return OrderCard(
                          orderNumber: s['orderNumber'],
                          status: s['status'],
                          isScanned: s['isScanned'],
                          isCompleted: s['isCompleted'],
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const ShipmentsBottomBar(),
    );
  }
}

class OrderCard extends StatelessWidget {
  final String orderNumber;
  final String status;
  final bool isScanned;
  final bool isCompleted;

  const OrderCard({
    super.key,
    required this.orderNumber,
    required this.status,
    this.isScanned = false,
    this.isCompleted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isCompleted ? const Color(0xFFB8F56C) : const Color(0xFFFF9B61),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  'Order No. $orderNumber',
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Flexible(
                child: Text(
                  'J&T Delivery Services',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Flexible(
                child: Text(
                  'Status: $status',
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: isCompleted ? Colors.green : Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text('Contents    : Ergo Chair'),
          const Text('Quantity    : 12'),
          const Text('Supplier    : Herman Miller'),
          const SizedBox(height: 16),
          ShipmentTimeline(
            steps: [
              const TimelineStep(
                icon: Icons.shopping_cart_outlined,
                label: 'Order Placed',
                date: '12 Aug 2025',
                completed: true,
              ),
              TimelineStep(
                icon: Icons.local_shipping_outlined,
                label: 'Order Arrived',
                date: '12 Aug 2025',
                completed: isCompleted,
              ),
              TimelineStep(
                icon: Icons.qr_code_scanner,
                label: 'Item Scanned',
                date: '12 Aug 2025',
                completed: isScanned,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
