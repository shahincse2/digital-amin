import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../models/plot_form_controllers.dart';
import '../providers/new_plot_form_provider.dart';
import 'new_plot_administrative_section.dart';
import 'new_plot_boundary_section.dart';
import 'new_plot_form_fields.dart';
import 'new_plot_identity_section.dart';
import 'new_plot_measurement_section.dart';

class NewPlotBody extends StatelessWidget {
  const NewPlotBody({
    super.key,
    required this.state,
    required this.notifier,
    required this.controllers,
    required this.isEditing,
    required this.onAddMeasurement,
    required this.onEditMeasurement,
    required this.onSave,
  });

  final NewPlotFormState state;
  final NewPlotFormNotifier notifier;
  final PlotFormControllers controllers;
  final bool isEditing;

  final VoidCallback onAddMeasurement;
  final VoidCallback onEditMeasurement;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NewPlotAdministrativeSection(
            location: state.location,
            notifier: notifier,
            jlController: controllers.jl,
          ),
          const SizedBox(height: 12),
          NewPlotTextField(
            controller: controllers.jl,
            hint: context.l10n.hintJlNo,
            numeric: true,
          ),
          const SizedBox(height: 24),
          NewPlotIdentitySection(controllers: controllers),
          const SizedBox(height: 24),
          NewPlotBoundarySection(controllers: controllers),
          const SizedBox(height: 24),
          NewPlotMeasurementSection(
            draft: state.draft,
            onAdd: onAddMeasurement,
            onEdit: onEditMeasurement,
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 60,
            child: FilledButton(
              onPressed: onSave,
              child: Text(
                isEditing ? context.l10n.saveChanges : context.l10n.savePlot,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
