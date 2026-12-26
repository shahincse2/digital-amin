import 'package:digital_amin/core/utils/digit_input_formatter.dart';
import 'package:flutter/material.dart';

/// দাম বা পরিমাণ লেখার ঘর (বাংলা বা ইংরেজি যেকোনো অঙ্ক লেখা যায়)।
class PriceNumberField extends StatelessWidget {
  const PriceNumberField({
    super.key,
    required this.controller,
    required this.label,
    required this.onChanged,
  });

  final TextEditingController controller;
  final String label;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: const TextStyle(fontSize: 20),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: const [DigitInputFormatter.decimal()],
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(fontSize: 17),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(width: 1.5),
        ),
      ),
    );
  }
}
