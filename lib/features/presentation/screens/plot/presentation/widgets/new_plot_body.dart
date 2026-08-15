import 'package:flutter/material.dart';

import '../../../../../../shared/widgets/app_bar_widget.dart';

import '../controllers/new_plot_controller.dart';
import 'new_plot_administrative_section.dart';
import 'new_plot_form_fields.dart';
import 'new_plot_identity_section.dart';
import 'new_plot_location_error.dart';
import 'new_plot_measurement_section.dart';

class NewPlotBody extends StatelessWidget {
  const NewPlotBody({
    super.key,
    required this.controller,
    required this.isEditing,
    required this.onAddMeasurement,
    required this.onEditMeasurement,
    required this.onSave,
  });

  final NewPlotController controller;
  final bool isEditing;

  final VoidCallback onAddMeasurement;
  final VoidCallback onEditMeasurement;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    if (controller.isLocationLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (controller.locationError != null) {
      return NewPlotLocationError(
        message: controller.locationError!,
        onRetry: controller.loadLocationData,
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          NewPlotAdministrativeSection(controller: controller),

          const SizedBox(height: 10),

          NewPlotTextField(
            controller: controller.jlController,
            hint: 'জে এল নং',
          ),

          const SizedBox(height: 24),

          NewPlotIdentitySection(controller: controller),

          const SizedBox(height: 24),

          NewPlotMeasurementSection(
            draft: controller.draft,
            onAdd: onAddMeasurement,
            onEdit: onEditMeasurement,
          ),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            height: 54,
            child: FilledButton(
              onPressed: onSave,
              child: Text(
                isEditing ? 'পরিবর্তন সংরক্ষণ করুন' : 'প্লট সংরক্ষণ করুন',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
