import 'package:flutter/material.dart';

class MeasurementInputFieldWithButton extends StatelessWidget {
  final bool isAddButton;
  final VoidCallback onPressed;
  final String? hintText;

  const MeasurementInputFieldWithButton({
    super.key,
    required this.isAddButton,
    required this.onPressed,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'ফুট/ফিট এর মাপ',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            // ইনপুট ফিল্ড
            Expanded(
              child: TextFormField(
                keyboardType: TextInputType.number,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                decoration: InputDecoration(
                  hintText: hintText,
                  hintStyle: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade500,
                  ),
                  fillColor: Colors.white,
                  filled: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.black26),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.black45),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // প্লাস অথবা ট্র্যাশ বাটন
            InkWell(
              onTap: onPressed,
              borderRadius: BorderRadius.circular(25),
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isAddButton
                      ? const Color(0x00e8f5e9) // প্লাস বাটনের হালকা সবুজ কালার
                      : const Color(
                          0xFFFBE9E7,
                        ), // ট্র্যাশ বাটনের হালকা লাল কালার
                ),
                child: Icon(
                  isAddButton ? Icons.add : Icons.delete_outline,
                  color: isAddButton
                      ? const Color(0xFF2E7D32)
                      : const Color(0xFFD32F2F),
                  size: 22,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
