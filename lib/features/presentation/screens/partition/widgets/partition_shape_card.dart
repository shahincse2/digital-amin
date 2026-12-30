import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../../land_price/widgets/land_price_card.dart';
import '../../land_price/widgets/price_number_field.dart';
import '../models/partition_shape.dart';
import '../models/partition_side.dart';
import 'partition_side_diagram.dart';

/// জমির আকার বাছা (আয়তক্ষেত্র / ট্রাপিজিয়াম / ত্রিভুজ) এবং সেই আকারের মাপের ঘর।
class PartitionShapeCard extends StatelessWidget {
  const PartitionShapeCard({
    super.key,
    required this.shape,
    required this.onShapeChanged,
    required this.side,
    required this.onSideChanged,
    required this.width,
    required this.sideA,
    required this.sideB,
    required this.onChanged,
  });

  final PartitionShape shape;
  final ValueChanged<PartitionShape> onShapeChanged;

  /// আয়তক্ষেত্রে কোন পাশ ঠিক থাকবে।
  final PartitionSide side;
  final ValueChanged<PartitionSide> onSideChanged;

  /// আয়তক্ষেত্রের ঠিক-রাখা পাশ, ট্রাপিজিয়ামের ১ম ও ২য় বাহু (ত্রিভুজে ২য় ঘরটাই ভূমি)।
  final TextEditingController width;
  final TextEditingController sideA;
  final TextEditingController sideB;
  final VoidCallback onChanged;

  String _shapeName(PartitionShape value, BuildContext context) {
    final l10n = context.l10n;
    switch (value) {
      case PartitionShape.rectangle:
        return l10n.partitionShapeRectangle;
      case PartitionShape.trapezoid:
        return l10n.partitionShapeTrapezoid;
      case PartitionShape.triangle:
        return l10n.partitionShapeTriangle;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return LandPriceCard(
      title: l10n.partitionShapeTitle,
      children: [
        Wrap(
          spacing: 8,
          children: [
            for (final value in PartitionShape.values)
              ChoiceChip(
                label: Text(
                  _shapeName(value, context),
                  style: const TextStyle(fontSize: 16),
                ),
                selected: value == shape,
                onSelected: (_) => onShapeChanged(value),
              ),
          ],
        ),
        const SizedBox(height: 12),
        ..._fields(context),
      ],
    );
  }

  List<Widget> _fields(BuildContext context) {
    final l10n = context.l10n;
    const help = TextStyle(fontSize: 15);

    switch (shape) {
      case PartitionShape.rectangle:
        return [
          Text(l10n.partitionFixedHelp, style: help),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: [
              for (final value in PartitionSide.values)
                ChoiceChip(
                  label: Text(
                    value == PartitionSide.width
                        ? l10n.partitionSideWidth
                        : l10n.partitionSideLength,
                    style: const TextStyle(fontSize: 16),
                  ),
                  selected: value == side,
                  onSelected: (_) => onSideChanged(value),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Center(child: PartitionSideDiagram(side: side)),
          const SizedBox(height: 12),
          PriceNumberField(
            controller: width,
            label: side == PartitionSide.width
                ? l10n.partitionFixedLabelWidth
                : l10n.partitionFixedLabelLength,
            onChanged: (_) => onChanged(),
          ),
        ];
      case PartitionShape.trapezoid:
        return [
          Text(l10n.partitionShapeHelpTrapezoid, style: help),
          const SizedBox(height: 12),
          PriceNumberField(
            controller: sideA,
            label: l10n.partitionSideFirstLabel,
            onChanged: (_) => onChanged(),
          ),
          const SizedBox(height: 12),
          PriceNumberField(
            controller: sideB,
            label: l10n.partitionSideSecondLabel,
            onChanged: (_) => onChanged(),
          ),
        ];
      case PartitionShape.triangle:
        return [
          Text(l10n.partitionShapeHelpTriangle, style: help),
          const SizedBox(height: 12),
          PriceNumberField(
            controller: sideB,
            label: l10n.partitionBaseLabel,
            onChanged: (_) => onChanged(),
          ),
        ];
    }
  }
}
