import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/material.dart';

import '../../converter/models/land_unit.dart';
import '../../converter/widgets/converter_unit_dropdown.dart';
import '../../land_price/widgets/price_number_field.dart';
import '../models/share_entry.dart';

/// একজনের ভাগ: শিরোনাম, বাদ দেওয়ার বোতাম, একক ও পরিমাণ।
class PartitionShareRow extends StatelessWidget {
  const PartitionShareRow({
    super.key,
    required this.number,
    required this.entry,
    required this.onChanged,
    required this.onUnitChanged,
    this.onRemove,
  });

  final int number;
  final ShareEntry entry;
  final VoidCallback onChanged;
  final ValueChanged<LandUnit> onUnitChanged;

  /// `null` হলে (একমাত্র ভাগ) বাদ দেওয়ার বোতাম থাকে না।
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l10n.partitionShareTitle('$number'.localized),
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (onRemove != null)
              IconButton(
                onPressed: onRemove,
                tooltip: l10n.partitionRemoveShare,
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                icon: const Icon(Icons.remove_circle_outline),
              ),
          ],
        ),
        ConverterUnitDropdown(
          key: ValueKey(entry.unit),
          value: entry.unit,
          onChanged: onUnitChanged,
        ),
        const SizedBox(height: 10),
        PriceNumberField(
          controller: entry.controller,
          label: l10n.partitionShareLabel,
          onChanged: (_) => onChanged(),
        ),
      ],
    );
  }
}
