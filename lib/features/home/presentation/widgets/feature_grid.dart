import 'package:flutter/material.dart';

import '../../../../../app/theme/theme.dart';
import 'feature_card.dart';

class FeatureGrid extends StatelessWidget {
  const FeatureGrid({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: AppSizes.gridSpacing,
      mainAxisSpacing: AppSizes.gridSpacing,
      childAspectRatio: 1.15,
      children: [
        FeatureCard(
          title: 'Calculator',
          icon: Icons.calculate_rounded,
          onTap: () {},
        ),
        FeatureCard(
          title: 'Converter',
          icon: Icons.swap_horiz_rounded,
          onTap: () {},
        ),
        FeatureCard(
          title: 'Saved Records',
          icon: Icons.bookmark_rounded,
          onTap: () {},
        ),
        FeatureCard(
          title: 'Search',
          icon: Icons.search_rounded,
          onTap: () {},
        ),
      ],
    );
  }
}