import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/utils/digit_input_formatter.dart';
import 'package:flutter/material.dart';

/// প্লট রেকর্ডের সার্চ ঘর। [numeric] হলে শুধু সংখ্যা লেখা যায়।
class PlotSearchBox extends StatefulWidget {
  const PlotSearchBox({
    super.key,
    required this.value,
    required this.hint,
    required this.numeric,
    this.allowSlash = false,
    required this.onChanged,
    required this.onClear,
  });

  final String value;
  final String hint;
  final bool numeric;

  /// দাগ নম্বর খুঁজলে `/` ও লেখা যায়।
  final bool allowSlash;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  State<PlotSearchBox> createState() => _PlotSearchFieldState();
}

class _PlotSearchFieldState extends State<PlotSearchBox> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(covariant PlotSearchBox oldWidget) {
    super.didUpdateWidget(oldWidget);
    // বাইরে থেকে (যেমন ক্লিয়ার করলে) মান বদলালে ঘরেও বদলায়।
    if (widget.value != _controller.text) {
      _controller.text = widget.value;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: BorderSide(color: color),
  );

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      onChanged: widget.onChanged,
      keyboardType: widget.numeric
          ? (widget.allowSlash ? TextInputType.datetime : TextInputType.number)
          : null,
      inputFormatters: widget.numeric
          ? [
              widget.allowSlash
                  ? const DigitInputFormatter.serial()
                  : const DigitInputFormatter.integer(),
            ]
          : null,
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 14,
        ),
        prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary),
        suffixIcon: widget.value.isEmpty
            ? null
            : IconButton(
                tooltip: context.l10n.commonClear,
                onPressed: widget.onClear,
                icon: const Icon(Icons.close, size: 19),
              ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: _border(AppColors.borderColor),
        enabledBorder: _border(AppColors.borderColor),
        focusedBorder: _border(AppColors.primaryColor),
      ),
    );
  }
}
