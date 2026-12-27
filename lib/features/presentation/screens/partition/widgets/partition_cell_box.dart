import 'package:flutter/material.dart';

import '../models/partition_cell.dart';
import '../services/partition_text.dart';
import '../../converter/services/land_converter_service.dart';
import '../../converter/models/land_unit.dart';

/// ছবির একটি ঘর: নাম, ক্ষেত্রফল (বর্গফুট ও শতক)।
class PartitionCellBox extends StatelessWidget {
  const PartitionCellBox({
    super.key,
    required this.cell,
    required this.color,
    required this.converter,
    this.minHeight = 120,
  });

  final PartitionCell cell;
  final Color color;
  final LandConverterService converter;
  final double minHeight;

  @override
  Widget build(BuildContext context) {
    final shotok = cell.squareFeet / converter.squareFeetPer(LandUnit.shotok);

    return Container(
      constraints: BoxConstraints(minHeight: minHeight),
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: color,
        border: Border.all(width: cell.isRemaining ? 1 : 2),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            cell.title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
          Text(
            '${PartitionText.number(cell.squareFeet)} ${LandUnit.squareFeet.shortLabel}',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14),
          ),
          Text(
            '${PartitionText.number(shotok)} ${LandUnit.shotok.shortLabel}',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }
}
