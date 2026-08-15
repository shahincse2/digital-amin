import 'package:flutter/material.dart';

class AddPlotDropdownField extends StatelessWidget {
  const AddPlotDropdownField({
    super.key,
    required this.label,
    required this.hint,
    required this.value,
    required this.items,
    required this.onChanged,
    this.required = false,
  });

  final String label;
  final String hint;
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final bool required;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      hint: Text(hint),
      items: items
          .map(
            (item) => DropdownMenuItem<String>(value: item, child: Text(item)),
          )
          .toList(),
      onChanged: items.isEmpty ? null : onChanged,
      validator: required
          ? (value) {
              if (value == null || value.isEmpty) {
                return '$label নির্বাচন করুন';
              }

              return null;
            }
          : null,
    );
  }
}
