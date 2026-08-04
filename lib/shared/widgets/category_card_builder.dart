import 'package:flutter/material.dart';

import 'category_card.dart';

class CategoryGridBuilder extends StatelessWidget {
  const CategoryGridBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    // ডেটা লিস্ট
    final List<Map<String, dynamic>> categories = const [
      {'icon': Icons.rule_outlined, 'label': 'নতুন হিসাব'},
      {'icon': Icons.import_export_outlined, 'label': 'একক কনভার্টার'},
      {'icon': Icons.search_off_outlined, 'label': 'প্লট খুঁজুন'},
      {'icon': Icons.folder_copy_outlined, 'label': 'প্লট রেকর্ড'},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 1.9,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        return CategoryCard(
          icon: category['icon'] as IconData,
          label: category['label'] as String,
          onTap: () {
            // ক্লিক অ্যাকশন
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('ক্লিক করেছেন: ${category['label']}'),
                duration: const Duration(seconds: 1),
              ),
            );
          },
        );
      },
    );
  }
}