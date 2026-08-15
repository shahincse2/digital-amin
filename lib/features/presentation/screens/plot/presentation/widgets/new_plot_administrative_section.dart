import 'package:flutter/material.dart';

import '../../data/bangladesh_location_data.dart';
import '../controllers/new_plot_controller.dart';
import 'new_plot_form_fields.dart';

class NewPlotAdministrativeSection extends StatelessWidget {
  const NewPlotAdministrativeSection({super.key, required this.controller});

  final NewPlotController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'প্রশাসনিক অবস্থান',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),

        const SizedBox(height: 8),

        // =====================================================
        // Division
        // =====================================================
        NewPlotDropdownField(
          value: controller.divisionId,
          hint: 'বিভাগ',
          items: BangladeshLocationData.divisions
              .map((item) => DropdownItem(value: item.id, label: item.bnName))
              .toList(),
          onChanged: controller.onDivisionChanged,
        ),

        const SizedBox(height: 10),

        // =====================================================
        // District
        // =====================================================
        NewPlotDropdownField(
          value: controller.districtId,
          hint: 'জেলা',
          enabled: controller.divisionId != null,
          items: controller.divisionId == null
              ? []
              : BangladeshLocationData.districts(controller.divisionId!)
                    .map(
                      (item) =>
                          DropdownItem(value: item.id, label: item.bnName),
                    )
                    .toList(),
          onChanged: controller.onDistrictChanged,
        ),

        const SizedBox(height: 10),

        // =====================================================
        // Upazila
        // =====================================================
        NewPlotDropdownField(
          value: controller.upazilaId,
          hint: 'উপজেলা',
          enabled: controller.districtId != null,
          items: controller.districtId == null
              ? []
              : BangladeshLocationData.upazilas(controller.districtId!)
                    .map(
                      (item) =>
                          DropdownItem(value: item.id, label: item.bnName),
                    )
                    .toList(),
          onChanged: controller.onUpazilaChanged,
        ),

        const SizedBox(height: 10),

        // =====================================================
        // Union
        // =====================================================
        NewPlotDropdownField(
          value: controller.unionId,
          hint: 'ইউনিয়ন',
          enabled: controller.upazilaId != null,
          items: controller.upazilaId == null
              ? []
              : BangladeshLocationData.unions(controller.upazilaId!)
                    .map(
                      (item) =>
                          DropdownItem(value: item.id, label: item.bnName),
                    )
                    .toList(),
          onChanged: controller.onUnionChanged,
        ),

        const SizedBox(height: 10),

        // =====================================================
        // Mouza
        // =====================================================
        NewPlotDropdownField(
          value: controller.mouza,
          hint: 'মৌজা / গ্রাম',
          enabled: controller.unionId != null,
          items: _mouzaItems(),
          onChanged: controller.onMouzaChanged,
        ),
      ],
    );
  }

  List<DropdownItem> _mouzaItems() {
    final items = <DropdownItem>[
      const DropdownItem(value: 'নমুনা মৌজা', label: 'নমুনা মৌজা'),
    ];

    final mouza = controller.mouza;

    if (mouza != null &&
        mouza.trim().isNotEmpty &&
        !items.any((item) => item.value == mouza)) {
      items.insert(0, DropdownItem(value: mouza, label: mouza));
    }

    return items;
  }
}
