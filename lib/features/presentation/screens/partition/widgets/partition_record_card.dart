import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/material.dart';

import '../../converter/services/land_converter_service.dart';
import '../../history/presentation/utils/history_text.dart';
import '../models/partition_record.dart';
import '../services/partition_text.dart';

/// সেভ করা একটি বাটোয়ারা; ছুঁলে খোলে, ডানে মোছার বোতাম।
class PartitionRecordCard extends StatelessWidget {
  const PartitionRecordCard({
    super.key,
    required this.record,
    required this.converter,
    required this.onOpen,
    required this.onDelete,
  });

  final PartitionRecord record;
  final LandConverterService converter;
  final VoidCallback onOpen;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    const small = TextStyle(fontSize: 15, color: AppColors.textSecondary);
    final total = record.totalValue * converter.squareFeetPer(record.totalUnit);

    return Card(
      elevation: 1.5,
      margin: EdgeInsets.zero,
      color: AppColors.cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: onOpen,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 4, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.partitionRecordTitle(
                        '${record.shares.length}'.localized,
                      ),
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.partitionRecordTotal(
                        PartitionText.amount(
                          total,
                          converter,
                          focus: record.totalUnit,
                        ),
                      ),
                      style: small,
                    ),
                    Text(
                      HistoryText.date(l10n, record.createdAt),
                      style: small,
                    ),
                  ],
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: l10n.partitionDelete,
            onPressed: onDelete,
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
    );
  }
}
