import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/app/extensions/utils_extension.dart';
import 'package:flutter/material.dart';

class ListCard extends StatelessWidget {
  const ListCard({
    super.key,
    required this.title,
    required this.time,
    required this.dagNumber,
    required this.shatakValue,
  });

  final String title;
  final String time;
  final int dagNumber;
  final double shatakValue;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: .zero,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: .symmetric(horizontal: 8, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$title: ${dagNumber.toStringAsFixed(2)} বর্গফুট',
                  style: context.theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'সময়ঃ $time',
                  style: context.theme.textTheme.bodySmall
                    ?..copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Text(
              '${dagNumber.toStringAsFixed(2)} শতক',
              style: context.theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
