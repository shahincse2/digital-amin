import 'package:flutter/material.dart';

import '../../app/app_colors.dart';

/// "একটি বাছুন" ধরনের ফিল্টার বাটন (সব / যাচাইকৃত / …)।
///
/// বাছাই করা বাটন শুধু রঙে নয়, ✓ চিহ্নেও বোঝা যায়। লেখা ভাঙতে পারে,
/// কাটা বা ছোট হয় না, তাই বড় ফন্টেও পুরো পড়া যায়।
class ChoiceButton extends StatelessWidget {
  const ChoiceButton({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 48),
          backgroundColor: selected ? AppColors.primaryColor : null,
          foregroundColor: selected ? Colors.white : Colors.black87,
          side: BorderSide(
            color: selected ? AppColors.primaryColor : Colors.grey.shade500,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (selected) ...[
              const ExcludeSemantics(child: Icon(Icons.check, size: 18)),
              const SizedBox(width: 4),
            ],
            Flexible(
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
