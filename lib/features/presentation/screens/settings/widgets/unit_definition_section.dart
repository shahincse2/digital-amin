import 'package:digital_amin/app/app_colors.dart';
import 'package:flutter/material.dart';

import 'setting_option_tile.dart';

/// একটি সেটিংয়ের বিকল্প।
class SettingOption<T> {
  const SettingOption({
    required this.value,
    required this.title,
    required this.description,
  });

  final T value;
  final String title;
  final String description;
}

/// শিরোনাম, ব্যাখ্যা ও কয়েকটি বিকল্পসহ একটি সেটিং-ভাগ।
class UnitDefinitionSection<T> extends StatelessWidget {
  const UnitDefinitionSection({
    super.key,
    required this.title,
    required this.hint,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  final String title;
  final String hint;
  final List<SettingOption<T>> options;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: AppColors.blackColor,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          hint,
          style: const TextStyle(fontSize: 15, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 10),
        for (final option in options) ...[
          SettingOptionTile(
            title: option.title,
            description: option.description,
            selected: option.value == selected,
            onTap: () => onSelected(option.value),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}
