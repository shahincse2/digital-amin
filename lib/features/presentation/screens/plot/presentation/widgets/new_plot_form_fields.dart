import 'package:digital_amin/core/utils/digit_input_formatter.dart';
import 'package:flutter/material.dart';
import 'package:digital_amin/app/app_colors.dart';

const double _kFieldFontSize = 17;

InputDecoration _decoration(String hint) {
  return InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(fontSize: _kFieldFontSize),
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
  );
}

class DropdownItem {
  const DropdownItem({required this.value, required this.label});

  final String value;
  final String label;
}

class NewPlotDropdownField extends StatelessWidget {
  const NewPlotDropdownField({
    super.key,
    required this.value,
    required this.hint,
    required this.items,
    required this.onChanged,
    this.enabled = true,
  });

  final String? value;
  final String hint;
  final List<DropdownItem> items;
  final ValueChanged<String?> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final validValue = items.any((item) => item.value == value) ? value : null;

    return DropdownButtonFormField<String>(
      initialValue: validValue,
      isExpanded: true,
      style: const TextStyle(
        fontSize: _kFieldFontSize,
        color: AppColors.blackColor,
      ),
      decoration: _decoration(hint),
      items: items
          .map(
            (item) => DropdownMenuItem<String>(
              value: item.value,
              child: Text(item.label),
            ),
          )
          .toList(),
      onChanged: enabled ? onChanged : null,
    );
  }
}

class NewPlotTextField extends StatelessWidget {
  const NewPlotTextField({
    super.key,
    required this.controller,
    required this.hint,
    this.numeric = false,
    this.allowSlash = false,
  });

  final TextEditingController controller;
  final String hint;

  /// `true` হলে শুধু সংখ্যা লেখা যায় (দাগ, খতিয়ান, জে.এল.)।
  final bool numeric;

  /// `true` হলে সংখ্যার সাথে `/` ও লেখা যায় (দাগ নম্বর, যেমন ১২৩/৪৫)।
  final bool allowSlash;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: const TextStyle(fontSize: _kFieldFontSize),
      // `/` চিহ্ন থাকা কিবোর্ডের জন্য datetime ধরন নেওয়া হয়েছে।
      keyboardType: numeric
          ? (allowSlash ? TextInputType.datetime : TextInputType.number)
          : null,
      inputFormatters: numeric
          ? [
              allowSlash
                  ? const DigitInputFormatter.serial()
                  : const DigitInputFormatter.integer(),
            ]
          : null,
      decoration: _decoration(hint),
    );
  }
}
