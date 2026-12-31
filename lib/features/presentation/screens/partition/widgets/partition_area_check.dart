import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../../converter/models/land_unit.dart';
import '../../converter/services/land_converter_service.dart';
import '../services/partition_text.dart';

/// চতুর্ভুজের মাপ থেকে জমির ক্ষেত্রফল এবং তা মোট জমির সঙ্গে মেলে কি না।
///
/// মিললে টিক, কম/বেশি হলে সতর্কতা (আইকন + লেখা, শুধু রঙ নয়)। ইউজার বাহুর মাপ বদলে মেলাতে পারবে।
class PartitionAreaCheck extends StatelessWidget {
  const PartitionAreaCheck({
    super.key,
    required this.measuredSquareFeet,
    required this.totalSquareFeet,
    required this.unit,
    required this.converter,
  });

  final double measuredSquareFeet;

  /// ইউজারের লেখা মোট জমি (বর্গফুটে); না লিখলে `null`।
  final double? totalSquareFeet;
  final LandUnit unit;
  final LandConverterService converter;

  /// মোট জমির এতটুকু (০.৫%) পর্যন্ত তফাত হাতে মাপার ভুল ধরে "মিলেছে" বলা হয়।
  static const tolerance = 0.005;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final total = totalSquareFeet;

    String text(double sqft) => PartitionText.value(sqft, unit, converter);
    final area = text(measuredSquareFeet);

    final IconData icon;
    final Color color;
    final String message;
    if (total == null || total <= 0) {
      icon = Icons.info_outline;
      color = scheme.onSurface;
      message = l10n.partitionAreaOnly(area);
    } else {
      final diff = measuredSquareFeet - total;
      if (diff.abs() <= total * tolerance) {
        icon = Icons.check_circle_outline;
        color = scheme.primary;
        message = l10n.partitionAreaMatch(area);
      } else {
        icon = Icons.warning_amber_rounded;
        color = scheme.error;
        message = diff < 0
            ? l10n.partitionAreaLess(area, text(-diff))
            : l10n.partitionAreaMore(area, text(diff));
      }
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExcludeSemantics(child: Icon(icon, color: color)),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            message,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
