import 'package:flutter/material.dart';

import '../../../../../app/theme/theme.dart';
import '../../domain/models/home_feature.dart';
import 'feature_card.dart';

class FeatureGrid extends StatelessWidget {
  const FeatureGrid({
    super.key, required this.features,
  });
  final List<HomeFeature> features;
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),

      itemCount: features.length,

      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: AppSpacing.lg,
        crossAxisSpacing: AppSpacing.lg,
        childAspectRatio: .95,
      ),

      itemBuilder: (context, index) {

        final feature = features[index];

        return FeatureCard(
          title: feature.title,
          icon: feature.icon,
          onTap: feature.onTap,
        );
      },
    );
  }
}