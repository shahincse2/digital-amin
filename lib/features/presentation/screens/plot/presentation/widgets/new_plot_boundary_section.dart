import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../models/plot_form_controllers.dart';
import 'new_plot_form_fields.dart';

/// চৌহদ্দি: উত্তর, দক্ষিণ, পূর্ব, পশ্চিমে কী আছে (সবই ঐচ্ছিক)।
class NewPlotBoundarySection extends StatelessWidget {
  const NewPlotBoundarySection({super.key, required this.controllers});

  final PlotFormControllers controllers;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final fields = [
      (l10n.boundaryNorth, controllers.north),
      (l10n.boundarySouth, controllers.south),
      (l10n.boundaryEast, controllers.east),
      (l10n.boundaryWest, controllers.west),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.plotSectionBoundaries,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        Text(l10n.boundaryHelp, style: const TextStyle(fontSize: 14)),
        for (final field in fields) ...[
          const SizedBox(height: 10),
          NewPlotTextField(
            controller: field.$2,
            hint: l10n.hintBoundary(field.$1),
          ),
        ],
      ],
    );
  }
}
