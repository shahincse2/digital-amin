import 'package:flutter/material.dart';

import '../controllers/new_plot_controller.dart';
import 'new_plot_form_fields.dart';

class NewPlotIdentitySection extends StatelessWidget {
  const NewPlotIdentitySection({super.key, required this.controller});

  final NewPlotController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'প্লট পরিচিতি',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),

        const SizedBox(height: 8),

        Row(
          children: [
            Expanded(
              child: NewPlotTextField(
                controller: controller.dagController,
                hint: 'দাগ নং *',
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: NewPlotTextField(
                controller: controller.khatianController,
                hint: 'খতিয়ান',
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        NewPlotTextField(
          controller: controller.ownerController,
          hint: 'মালিকের নাম',
        ),
      ],
    );
  }
}
