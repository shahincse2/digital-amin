import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape_measurement.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/calculator/state/calculator_state.dart';
import 'package:digital_amin/features/presentation/screens/calculator/widgets/land_shape_chips.dart';
import 'package:digital_amin/features/presentation/screens/calculator/widgets/measurement_card_section.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/material.dart';
import 'package:digital_amin/app/app_colors.dart';

/// একটি "জমির অংশ": আকৃতি বাছাই ও মাপের ঘর।
class CalculatorPartCard extends StatelessWidget {
  const CalculatorPartCard({
    super.key,
    required this.part,
    required this.number,
    required this.method,
    required this.resetCount,
    required this.canRemove,
    required this.onShapeSelected,
    required this.onRemove,
    required this.onMeasurementChanged,
  });

  final CalculatorPart part;

  /// ব্যবহারকারীকে দেখানোর ক্রমিক নম্বর (১ থেকে)।
  final int number;
  final MeasurementMethod method;

  /// বদলালে ঘরগুলো ফাঁকা হয় (রিসেট)।
  final int resetCount;
  final bool canRemove;
  final ValueChanged<LandShape> onShapeSelected;
  final VoidCallback onRemove;
  final ValueChanged<LandShapeMeasurement> onMeasurementChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  context.l10n.calcPartTitle('$number'.localized),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (canRemove)
                IconButton(
                  onPressed: onRemove,
                  tooltip: context.l10n.calcRemovePart,
                  icon: const Icon(Icons.delete_outline, size: 20),
                ),
            ],
          ),
          const SizedBox(height: 8),
          LandShapeChips(selected: part.shape, onSelected: onShapeSelected),
          const SizedBox(height: 14),
          MeasurementCardSection(
            measurementMethod: method,
            landShape: part.shape,
            resetCount: resetCount,
            onMeasurementChanged: onMeasurementChanged,
          ),
        ],
      ),
    );
  }
}
