import 'package:flutter/material.dart';
import 'package:digital_amin/app/app_colors.dart';

import '../models/conversion_result.dart';
import '../models/land_unit.dart';
import 'converter_result_card.dart';

class ConverterResultList
    extends StatelessWidget {
  const ConverterResultList({
    super.key,
    required this.results,
    required this.selectedUnit,
  });

  final List<ConversionResult>
  results;

  final LandUnit selectedUnit;

  @override
  Widget build(
      BuildContext context) {
    if (results.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.ads_click_outlined,
              color: AppColors.textSecondary,
              size: 18,
            ),
            SizedBox(width: 4),

            Expanded(
              child: Text(
                'রূপান্তরিত ফলাফল (বিস্তারিত দেখতে ট্যাপ করুন):',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(
          height: 12,
        ),

        ...results.map(
              (result) {
            return Padding(
              padding:
              const EdgeInsets.only(
                bottom: 10,
              ),
              child:
              ConverterResultCard(
                result: result,
                isSelected:
                result.unit ==
                    selectedUnit,
              ),
            );
          },
        ),
      ],
    );
  }
}