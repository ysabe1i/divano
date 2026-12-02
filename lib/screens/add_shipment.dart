import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AddShipmentScreen extends StatefulWidget {
  const AddShipmentScreen({super.key});

  @override
  State<AddShipmentScreen> createState() => _AddShipmentScreenState();
}

class _ItemRow {
  final name = TextEditingController();
  final quantity = TextEditingController();

  void dispose() {
    name.dispose();
    quantity.dispose();
  }
}

class _AddShipmentScreenState extends State<AddShipmentScreen> {
  final List<_ItemRow> _items = [];

  @override
  void dispose() {
    for (final item in _items) {
      item.dispose();
    }
    super.dispose();
  }

  void _addItem() => setState(() => _items.add(_ItemRow()));

  void _removeItem(_ItemRow item) {
    setState(() => _items.remove(item));
    item.dispose();
  }

  static const _labelStyle = TextStyle(fontWeight: FontWeight.bold);

  Widget _labeled(String label, Widget field) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: _labelStyle),
        const SizedBox(height: 8),
        field,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        leading: IconButton(
          tooltip: 'Back',
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Add Shipment',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ),
      body: SingleChildScrollView(
        // Extra bottom space so the floating button never covers the last field.
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _labeled('Recipient Name :', _buildTextField('Recipient Name')),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _labeled(
                    'Order Date :',
                    _buildTextField('DD/MMM/YYYY'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _labeled(
                    'Quantity :',
                    _buildTextField('Quantity', number: true),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _labeled('Courier :', _buildTextField('Courier')),
            const SizedBox(height: 16),
            _labeled(
              'Tracking Link :',
              _buildTextField('Tracking Link', keyboard: TextInputType.url),
            ),
            const SizedBox(height: 16),
            _labeled(
              'Recipient Address :',
              _buildTextField('Recipient Address', maxLines: 5),
            ),
            const SizedBox(height: 24),
            const Row(
              children: [
                Icon(Icons.list, size: 24),
                SizedBox(width: 8),
                Text(
                  'Item List',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ],
            ),
            const SizedBox(height: 16),
            for (final item in _items)
              Padding(
                key: ObjectKey(item),
                padding: const EdgeInsets.only(bottom: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: _buildTextField('Item Name', controller: item.name),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: _buildTextField(
                        'Quantity',
                        controller: item.quantity,
                        number: true,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Remove item',
                      icon: const Icon(Icons.close),
                      onPressed: () => _removeItem(item),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addItem,
        label: const Text('Add Item'),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
    );
  }

  Widget _buildTextField(
    String hintText, {
    TextEditingController? controller,
    int maxLines = 1,
    bool number = false,
    TextInputType? keyboard,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: number ? TextInputType.number : keyboard,
      inputFormatters: number ? [FilteringTextInputFormatter.digitsOnly] : null,
      decoration: InputDecoration(
        hintText: hintText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: const Color(0xFFF0F0F0),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
    );
  }
}
