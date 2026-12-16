import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/widgets/land_shape_chips.dart';
import 'package:flutter/material.dart';
import 'package:digital_amin/app/app_colors.dart';

/// নতুন অংশের আকৃতি বাছাইয়ের নিচের শিট। বাতিল করলে `null` দেয়।
Future<LandShape?> showShapePickerSheet(BuildContext context) {
  return showModalBottomSheet<LandShape>(
    context: context,
    backgroundColor: AppColors.whiteColor,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'জমির আকৃতি নির্বাচন করুন',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              LandShapeChips(
                selected: null,
                onSelected: (shape) => Navigator.pop(sheetContext, shape),
              ),
            ],
          ),
        ),
      );
    },
  );
}
