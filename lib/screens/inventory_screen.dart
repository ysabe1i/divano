import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/custom_navbar.dart';
import '../widgets/screen_header.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  static const sortOptions = ['Name', 'Supplier', 'Quantity'];
  String selectedSort = 'Name';

  // Sample inventory data
  final List<_InventoryItem> items = const [
    _InventoryItem(
      name: 'Headphone Stand',
      supplier: 'Ashley',
      quantity: 201,
      imagePath: 'assets/images/Headphone_Stand.png',
    ),
    _InventoryItem(
      name: 'Wacky Chair',
      supplier: 'Seane',
      quantity: 301,
      imagePath: 'assets/images/Wacky_Chair.png',
    ),
    _InventoryItem(
      name: 'Caroline Desk',
      supplier: 'Anouschka',
      quantity: 401,
      imagePath: 'assets/images/Caroline_Desk.png',
    ),
  ];

  List<_InventoryItem> get sortedItems {
    final list = [...items];
    switch (selectedSort) {
      case 'Supplier':
        list.sort((a, b) => a.supplier.compareTo(b.supplier));
      case 'Quantity':
        // Highest stock first.
        list.sort((a, b) => b.quantity.compareTo(a.quantity));
      default:
        list.sort((a, b) => a.name.compareTo(b.name));
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final visible = sortedItems;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18).copyWith(top: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ScreenHeader(title: 'Inventory'),
              const SizedBox(height: 20),

              // Sorting row
              Row(
                children: [
                  const Text(
                    'Sort by: ',
                    style: TextStyle(
                      color: AppColors.green,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    height: 32,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.green),
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: selectedSort,
                        dropdownColor: AppColors.background,
                        iconEnabledColor: AppColors.green,
                        style: const TextStyle(
                          color: AppColors.green,
                          fontSize: 13,
                        ),
                        items: [
                          for (final val in sortOptions)
                            DropdownMenuItem(value: val, child: Text(val)),
                        ],
                        onChanged: (val) {
                          if (val != null) setState(() => selectedSort = val);
                        },
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.only(bottom: 16),
                  itemCount: visible.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 16),
                  itemBuilder: (context, index) =>
                      _InventoryCard(item: visible[index]),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomNavBar(selectedIndex: 3),
    );
  }
}

class _InventoryItem {
  final String name;
  final String supplier;
  final int quantity;
  final String imagePath;

  const _InventoryItem({
    required this.name,
    required this.supplier,
    required this.quantity,
    required this.imagePath,
  });
}

class _InventoryCard extends StatelessWidget {
  final _InventoryItem item;

  const _InventoryCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final detailStyle = TextStyle(
      color: AppColors.green.withValues(alpha: 0.8),
      fontSize: 13,
    );

    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(15),
      ),
      padding: const EdgeInsets.all(16),
      height: 150,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              item.imagePath,
              height: 70,
              width: 70,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: AppColors.green, fontSize: 25),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Supplier: ${item.supplier}',
                        style: detailStyle,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text('Quantity: ${item.quantity}', style: detailStyle),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
