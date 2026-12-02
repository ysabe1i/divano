import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/screen_header.dart';

class _Transaction {
  final String title;
  final String subtitle;
  final String status;
  final int amount; // units moved
  final DateTime date;

  const _Transaction(
    this.title,
    this.subtitle,
    this.status,
    this.amount,
    this.date,
  );
}

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  static const sortOptions = ['Date', 'Amount', 'Name'];

  bool isIncomingSelected = false;
  String selectedSort = 'Date';

  // Sample data
  static final _incoming = [
    _Transaction('Ergo Chair', 'Received from Herman Miller.', 'Completed', 12, DateTime(2025, 8, 12)),
    _Transaction('Desk Lamp', 'Received from Lumina Co.', 'Completed', 30, DateTime(2025, 8, 9)),
    _Transaction('Monitor Arm', 'Received from Ergotron.', 'Pending', 8, DateTime(2025, 8, 14)),
  ];

  static final _outgoing = [
    _Transaction('Headphone Stand', 'Sent to Juan Dela Cruz.', 'Completed', 5, DateTime(2025, 8, 11)),
    _Transaction('Wacky Chair', 'Sent to Gion Lobo.', 'In Transit', 2, DateTime(2025, 8, 13)),
    _Transaction('Caroline Desk', 'Sent to Gion Lobo.', 'In Transit', 1, DateTime(2025, 8, 15)),
  ];

  List<_Transaction> get _visible {
    final list = [...(isIncomingSelected ? _incoming : _outgoing)];
    switch (selectedSort) {
      case 'Amount':
        list.sort((a, b) => b.amount.compareTo(a.amount));
      case 'Name':
        list.sort((a, b) => a.title.compareTo(b.title));
      default:
        list.sort((a, b) => b.date.compareTo(a.date)); // newest first
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final transactions = _visible;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18).copyWith(top: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ScreenHeader(title: 'Transaction'),
              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: _buildToggleButton(
                      label: 'Incoming',
                      isSelected: isIncomingSelected,
                      onTap: () => setState(() => isIncomingSelected = true),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildToggleButton(
                      label: 'Outgoing',
                      isSelected: !isIncomingSelected,
                      onTap: () => setState(() => isIncomingSelected = false),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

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

              const SizedBox(height: 20),

              Expanded(
                child: ListView.separated(
                  itemCount: transactions.length,
                  separatorBuilder: (_, _) =>
                      const Divider(color: Colors.white12, height: 1),
                  itemBuilder: (context, index) =>
                      _TransactionRow(transaction: transactions[index]),
                ),
              ),

              // Back button at bottom
              Center(
                child: InkResponse(
                  onTap: () => Navigator.pop(context),
                  child: Image.asset(
                    'assets/images/back_button.png',
                    width: 60,
                    height: 60,
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildToggleButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(7),
      child: Container(
        height: 32,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.green : Colors.transparent,
          borderRadius: BorderRadius.circular(7),
          border: Border.all(color: AppColors.green),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.black : AppColors.green,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

class _TransactionRow extends StatelessWidget {
  final _Transaction transaction;

  const _TransactionRow({required this.transaction});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Image.asset(
            'assets/images/box_transc_icon.png',
            width: 30,
            height: 30,
            color: AppColors.green,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: const TextStyle(
                    color: AppColors.green,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${transaction.subtitle}  ·  ${transaction.amount} pcs',
                  style: TextStyle(
                    color: AppColors.green.withValues(alpha: 0.6),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.green),
            ),
            child: Text(
              transaction.status,
              style: const TextStyle(
                color: AppColors.green,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
