import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomDropdown<T> extends StatelessWidget {
  final String label;
  final Rx<T?> selectedValue;
  final List<T> items;
  final String Function(T) itemToString;

  const CustomDropdown({
    Key? key,
    required this.label,
    required this.selectedValue,
    required this.items,
    required this.itemToString,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // Ensure selectedValue exists in items
      final hasSelected =
          selectedValue.value != null && items.contains(selectedValue.value);

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade400),
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButton<T>(
              isExpanded: true,
              underline: const SizedBox(),
              value: hasSelected ? selectedValue.value : null,
              hint: Text(
                'Select $label',
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.normal,
                    overflow: TextOverflow.ellipsis),
              ),
              items: items.map((item) {
                return DropdownMenuItem<T>(
                  value: item,
                  child: Text(itemToString(item)),
                );
              }).toList(),
              onChanged: (value) {
                selectedValue.value = value;
              },
            ),
          ),
        ],
      );
    });
  }
}
