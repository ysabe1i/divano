import 'package:flutter/material.dart';
import '../widgets/filter_buttons.dart';
import '../widgets/shipment_timeline.dart';
import '../widgets/shipments_app_bar.dart';
import '../widgets/shipments_bottom_bar.dart';

class OutgoingPackage extends StatefulWidget {
  const OutgoingPackage({super.key});

  @override
  State<OutgoingPackage> createState() => _OutgoingPackageState();
}

class _OutgoingPackageState extends State<OutgoingPackage> {
  static const filters = ['All Orders', 'Delivered', 'In Transit'];

  final List<Map<String, dynamic>> allShipments = const [
    {
      'orderNumber': '54321',
      'status': 'Delivered',
      'isDelivered': true,
      'isInTransit': true,
      'recipient': 'Juan Dela Cruz',
    },
    {
      'orderNumber': '65432',
      'status': 'In Transit',
      'isDelivered': false,
      'isInTransit': true,
      'recipient': 'Gion Lobo',
    },
    {
      'orderNumber': '09876',
      'status': 'In Transit',
      'isDelivered': false,
      'isInTransit': true,
      'recipient': 'Gion Lobo',
    },
  ];

  String currentFilter = 'All Orders';

  List<Map<String, dynamic>> get filteredShipments {
    switch (currentFilter) {
      case 'Delivered':
        return allShipments.where((s) => s['isDelivered'] == true).toList();
      case 'In Transit':
        // Still on the way: shipped but not yet delivered.
        return allShipments
            .where((s) => s['isInTransit'] == true && s['isDelivered'] == false)
            .toList();
      default:
        return allShipments;
    }
  }

  @override
  Widget build(BuildContext context) {
    final shipments = filteredShipments;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const ShipmentsAppBar(isIncoming: false),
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
                        return OutgoingOrderCard(
                          orderNumber: s['orderNumber'],
                          status: s['status'],
                          isDelivered: s['isDelivered'],
                          isInTransit: s['isInTransit'],
                          recipient: s['recipient'],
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

class OutgoingOrderCard extends StatelessWidget {
  final String orderNumber;
  final String status;
  final bool isDelivered;
  final bool isInTransit;
  final String recipient;

  const OutgoingOrderCard({
    super.key,
    required this.orderNumber,
    required this.status,
    this.isDelivered = false,
    this.isInTransit = false,
    required this.recipient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDelivered ? const Color(0xFFB8F56C) : const Color(0xFFFF9B61),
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
              const Text(
                'LBC',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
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
                  color: isDelivered ? Colors.green : Colors.orange,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text('Contents    : Ergo Chair'),
          const Text('Quantity    : 12'),
          Text('Recipient   : $recipient'),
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
                label: 'In Transit',
                date: '12 Aug 2025',
                completed: isInTransit,
              ),
              TimelineStep(
                icon: Icons.check_circle_outline,
                label: 'Order Delivered',
                date: '12 Aug 2025',
                completed: isDelivered,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
