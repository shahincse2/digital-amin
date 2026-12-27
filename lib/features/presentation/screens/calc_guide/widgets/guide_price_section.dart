import 'package:digital_amin/core/settings/settings_provider.dart';
import 'package:digital_amin/core/utils/number_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../converter/models/land_unit.dart';
import '../../land_price/widgets/land_price_input_card.dart';
import '../../land_price/widgets/land_price_quantity_card.dart';
import '../services/price_work.dart';
import 'guide_output.dart';

/// জমির মূল্য: জমির মূল্য ট্যাবের একই দুই কার্ড, নিচে খাতা।
class GuidePriceSection extends ConsumerStatefulWidget {
  const GuidePriceSection({super.key});

  @override
  ConsumerState<GuidePriceSection> createState() => _State();
}

class _State extends ConsumerState<GuidePriceSection> {
  final TextEditingController _price = TextEditingController();
  final TextEditingController _amount = TextEditingController();
  LandUnit _priceUnit = LandUnit.shotok;
  LandUnit _amountUnit = LandUnit.katha;

  @override
  void dispose() {
    _price.dispose();
    _amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final units = ref.watch(landUnitSystemProvider);
    final price = NumberParser.tryParse(_price.text);
    final amount = NumberParser.tryParse(_amount.text);
    void refresh([Object? _]) => setState(() {});

    return Column(
      children: [
        LandPriceInputCard(
          controller: _price,
          selectedUnit: _priceUnit,
          onChanged: refresh,
          onUnitChanged: (unit) => setState(() => _priceUnit = unit),
        ),
        const SizedBox(height: 14),
        LandPriceQuantityCard(
          controller: _amount,
          selectedUnit: _amountUnit,
          onChanged: refresh,
          onUnitChanged: (unit) => setState(() => _amountUnit = unit),
        ),
        const SizedBox(height: 14),
        GuideOutput(
          makeSteps: price == null || amount == null
              ? null
              : () => priceWork(
                  price: price,
                  priceUnit: _priceUnit,
                  amount: amount,
                  amountUnit: _amountUnit,
                  units: units,
                ),
        ),
      ],
    );
  }
}
