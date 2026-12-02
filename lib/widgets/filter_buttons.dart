import 'package:flutter/material.dart';

/// Row of pill buttons where exactly one option is selected.
class FilterButtons extends StatelessWidget {
  final List<String> options;
  final String selected;
  final ValueChanged<String> onSelected;

  const FilterButtons({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < options.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child: ElevatedButton(
              onPressed: () => onSelected(options[i]),
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: selected == options[i]
                    ? Colors.black
                    : Colors.white,
                foregroundColor: selected == options[i]
                    ? Colors.white
                    : Colors.black,
                side: selected == options[i]
                    ? null
                    : const BorderSide(color: Colors.grey),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: FittedBox(child: Text(options[i])),
            ),
          ),
        ],
      ],
    );
  }
}
