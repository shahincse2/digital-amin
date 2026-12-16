import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/utils/land_shape_icon.dart';
import 'package:flutter/material.dart';

/// জমির আকৃতি বাছাইয়ের চিপের সারি। [selected] `null` হলে কোনোটিই চিহ্নিত নয়।
class LandShapeChips extends StatelessWidget {
  const LandShapeChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final LandShape? selected;
  final ValueChanged<LandShape> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final shape in LandShape.values)
            Padding(
              padding: const EdgeInsets.only(right: 5),
              child: _chip(shape),
            ),
        ],
      ),
    );
  }

  Widget _chip(LandShape shape) {
    final isSelected = shape == selected;
    final color = isSelected ? AppColors.whiteColor : AppColors.blackColor;

    return ChoiceChip(
      selected: isSelected,
      selectedColor: AppColors.primaryColor,
      showCheckmark: false,
      avatar: Icon(shape.icon, size: 17, color: color),
      labelStyle: TextStyle(color: color),
      label: Text(shape.label),
      onSelected: (_) => onSelected(shape),
    );
  }
}
