import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/settings/settings_provider.dart';
import 'package:digital_amin/core/utils/number_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../calculator/models/group_title.dart';
import '../../calculator/models/land_shape.dart';
import '../../land_price/widgets/land_price_card.dart';
import '../../land_price/widgets/price_number_field.dart';
import '../services/shape_work.dart';
import 'guide_output.dart';

/// আকৃতির ক্ষেত্রফল: আকৃতি বেছে ফুটে মাপ লেখা।
class GuideShapeSection extends ConsumerStatefulWidget {
  const GuideShapeSection({super.key});

  @override
  ConsumerState<GuideShapeSection> createState() => _State();
}

class _State extends ConsumerState<GuideShapeSection> {
  final List<TextEditingController> _fields = List.generate(
    3,
    (_) => TextEditingController(),
  );
  LandShape _shape = LandShape.rectangle;

  @override
  void dispose() {
    for (final field in _fields) {
      field.dispose();
    }
    super.dispose();
  }

  /// এই আকৃতির ঘরের নাম-চাবি, ক্রমে।
  List<String> _keys() => switch (_shape) {
    LandShape.rectangle => [GroupTitle.length, GroupTitle.width],
    LandShape.square => [GroupTitle.side],
    LandShape.triangle => [
      GroupTitle.side1,
      GroupTitle.side2,
      GroupTitle.side3,
    ],
    LandShape.trapezium => [
      GroupTitle.parallel1,
      GroupTitle.parallel2,
      GroupTitle.height,
    ],
    LandShape.circle => [GroupTitle.radius],
    LandShape.polygon => const [],
  };

  /// সব ঘর পূরণ ও ০-র চেয়ে বড় হলে মানগুলো; নইলে `null`।
  List<double>? _inputs(int count) {
    final values = [
      for (var i = 0; i < count; i++) NumberParser.tryParse(_fields[i].text),
    ];
    if (values.any((v) => v == null || v <= 0)) return null;
    return [for (final v in values) v!];
  }

  @override
  Widget build(BuildContext context) {
    final units = ref.watch(landUnitSystemProvider);
    final keys = _keys();
    final inputs = _inputs(keys.length);

    return Column(
      children: [
        LandPriceCard(
          title: context.l10n.guideSectionShape,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final shape in guideShapes)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 8),
                      child: ChoiceChip(
                        label: Text(
                          shape.label,
                          style: const TextStyle(fontSize: 16),
                        ),
                        selected: shape == _shape,
                        onSelected: (_) => setState(() => _shape = shape),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              context.l10n.guideShapeFeetNote,
              style: const TextStyle(fontSize: 14),
            ),
            for (var i = 0; i < keys.length; i++) ...[
              const SizedBox(height: 12),
              PriceNumberField(
                controller: _fields[i],
                label: GroupTitle.display(keys[i]),
                onChanged: (_) => setState(() {}),
              ),
            ],
          ],
        ),
        const SizedBox(height: 14),
        GuideOutput(
          makeSteps: inputs == null
              ? null
              : () => shapeWork(shape: _shape, inputs: inputs, units: units),
        ),
      ],
    );
  }
}
