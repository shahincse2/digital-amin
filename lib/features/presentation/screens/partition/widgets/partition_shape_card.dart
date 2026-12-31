import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../../land_price/widgets/land_price_card.dart';
import '../../land_price/widgets/price_number_field.dart';
import '../models/partition_shape.dart';
import '../models/partition_side.dart';
import '../models/quad_start.dart';
import 'partition_quad_diagram.dart';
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
    required this.sideC,
    required this.sideD,
    required this.diagonal,
    required this.isInvalid,
    required this.diagonalIsBd,
    required this.onDiagonalChanged,
    required this.quadFlip,
    required this.onQuadFlipChanged,
    required this.quadStart,
    required this.onQuadStartChanged,
    this.areaNote,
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

  /// চতুর্ভুজের খ–গ বাহু, ঘ–ক বাহু ও ক–গ কর্ণ। (ক–খ = [sideA], গ–ঘ = [sideB])
  final TextEditingController sideC;
  final TextEditingController sideD;
  final TextEditingController diagonal;

  /// চতুর্ভুজের মাপে আকার না মিললে `true`; তখন ঘরের নিচে কারণ লেখা দেখায়।
  final bool isInvalid;

  /// দেওয়া কর্ণ খ–ঘ (`true`) না ক–গ (`false`)।
  final bool diagonalIsBd;
  final ValueChanged<bool> onDiagonalChanged;

  /// চতুর্ভুজে ভাগ কোন বাহু থেকে শুরু।
  final QuadStart quadStart;

  /// অংশ ১ বাহুর দ্বিতীয় মাথার কোণ থেকে শুরু কি না।
  final bool quadFlip;
  final ValueChanged<bool> onQuadFlipChanged;
  final ValueChanged<QuadStart> onQuadStartChanged;

  /// চতুর্ভুজের মাপ থেকে ক্ষেত্রফল ও মোট জমির সঙ্গে মিলের বার্তা (মাপ ঠিক থাকলে)।
  final Widget? areaNote;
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
      case PartitionShape.quadrilateral:
        return l10n.partitionShapeQuadrilateral;
    }
  }

  String _cornerLetter(int index, BuildContext context) {
    final l10n = context.l10n;
    return [
      l10n.partitionCornerA,
      l10n.partitionCornerB,
      l10n.partitionCornerC,
      l10n.partitionCornerD,
    ][index];
  }

  String _startName(QuadStart value, BuildContext context) {
    final l10n = context.l10n;
    switch (value) {
      case QuadStart.da:
        return l10n.partitionQuadStartAd;
      case QuadStart.bc:
        return l10n.partitionQuadStartBc;
      case QuadStart.ab:
        return l10n.partitionQuadStartAb;
      case QuadStart.cd:
        return l10n.partitionQuadStartCd;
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
          runSpacing: 8,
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
            runSpacing: 8,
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
      case PartitionShape.quadrilateral:
        Widget field(TextEditingController c, String label) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: PriceNumberField(
            controller: c,
            label: label,
            onChanged: (_) => onChanged(),
          ),
        );
        return [
          Text(l10n.partitionShapeHelpQuad, style: help),
          const SizedBox(height: 12),
          Center(child: PartitionQuadDiagram(diagonalBd: diagonalIsBd)),
          const SizedBox(height: 12),
          field(sideA, l10n.partitionQuadLabelAB),
          field(sideC, l10n.partitionQuadLabelBC),
          field(sideB, l10n.partitionQuadLabelCD),
          field(sideD, l10n.partitionQuadLabelDA),
          Text(
            l10n.partitionQuadDiagTitle,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final isBd in const [false, true])
                ChoiceChip(
                  label: Text(
                    isBd ? l10n.partitionQuadDiagBd : l10n.partitionQuadDiagAc,
                    style: const TextStyle(fontSize: 16),
                  ),
                  selected: isBd == diagonalIsBd,
                  onSelected: (_) => onDiagonalChanged(isBd),
                ),
            ],
          ),
          const SizedBox(height: 12),
          field(
            diagonal,
            diagonalIsBd
                ? l10n.partitionQuadLabelDiagonalBd
                : l10n.partitionQuadLabelDiagonal,
          ),
          ?areaNote,
          const SizedBox(height: 8),
          Text(
            l10n.partitionQuadStartTitle,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final value in QuadStart.values)
                ChoiceChip(
                  label: Text(
                    _startName(value, context),
                    style: const TextStyle(fontSize: 16),
                  ),
                  selected: value == quadStart,
                  onSelected: (_) => onQuadStartChanged(value),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            l10n.partitionQuadCornerTitle,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final flip in const [false, true])
                ChoiceChip(
                  label: Text(
                    l10n.partitionQuadFromCorner(
                      _cornerLetter(quadStart.startCorner(flip: flip), context),
                    ),
                    style: const TextStyle(fontSize: 16),
                  ),
                  selected: flip == quadFlip,
                  onSelected: (_) => onQuadFlipChanged(flip),
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (isInvalid)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ExcludeSemantics(
                  child: Icon(
                    Icons.error_outline,
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(child: Text(l10n.partitionQuadInvalid, style: help)),
              ],
            ),
        ];
    }
  }
}
