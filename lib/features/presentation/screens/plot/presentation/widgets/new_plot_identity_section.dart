import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../models/plot_form_controllers.dart';
import 'new_plot_form_fields.dart';

class NewPlotIdentitySection extends StatelessWidget {
  const NewPlotIdentitySection({super.key, required this.controllers});

  final PlotFormControllers controllers;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.plotSectionIdentity,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: NewPlotTextField(
                controller: controllers.dag,
                hint: context.l10n.hintDag,
                numeric: true,
                allowSlash: true,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: NewPlotTextField(
                controller: controllers.khatian,
                hint: context.l10n.hintKhatian,
                numeric: true,
                allowSlash: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        NewPlotTextField(
          controller: controllers.owner,
          hint: context.l10n.infoOwner,
        ),
      ],
    );
  }
}
