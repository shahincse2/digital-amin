import 'package:digital_amin/app/app_colors.dart';
import 'package:flutter/material.dart';

/// দেওয়া মাপের এক লাইন। "যা দিয়েছেন → ফুট-ইঞ্চি" হলে রূপান্তরিত অংশ ডান দিকে।
class InputLineRow extends StatelessWidget {
  const InputLineRow({super.key, required this.line});

  final String line;

  static const String _arrow = ' → ';

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(fontSize: 15, color: AppColors.textSecondary);
    final at = line.indexOf(_arrow);

    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: at < 0
          ? Text(line, style: style)
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: Text(line.substring(0, at), style: style)),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    '→ ${line.substring(at + _arrow.length)}',
                    textAlign: TextAlign.end,
                    style: style,
                  ),
                ),
              ],
            ),
    );
  }
}
