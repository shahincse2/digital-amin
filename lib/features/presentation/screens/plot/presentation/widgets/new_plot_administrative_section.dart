import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../../data/bangladesh_location_data.dart';
import '../models/plot_location.dart';
import '../providers/new_plot_form_provider.dart';
import 'new_plot_form_fields.dart';
import 'new_plot_mouza_field.dart';

class NewPlotAdministrativeSection extends StatelessWidget {
  const NewPlotAdministrativeSection({
    super.key,
    required this.location,
    required this.notifier,
    required this.jlController,
  });

  final PlotLocation location;
  final NewPlotFormNotifier notifier;
  final TextEditingController jlController;

  @override
  Widget build(BuildContext context) {
    final divisionId = location.divisionId;
    final districtId = location.districtId;
    final upazilaId = location.upazilaId;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.plotSectionAdmin,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        _dropdown(
          hint: context.l10n.infoDivision,
          value: divisionId,
          items: [
            for (final i in BangladeshLocationData.divisions)
              DropdownItem(value: i.id, label: i.bnName),
          ],
          onChanged: notifier.selectDivision,
        ),
        const SizedBox(height: 10),
        _dropdown(
          hint: context.l10n.infoDistrict,
          value: districtId,
          items: [
            if (divisionId != null)
              for (final i in BangladeshLocationData.districts(divisionId))
                DropdownItem(value: i.id, label: i.bnName),
          ],
          enabled: divisionId != null,
          onChanged: notifier.selectDistrict,
        ),
        const SizedBox(height: 10),
        _dropdown(
          hint: context.l10n.infoUpazila,
          value: upazilaId,
          items: [
            if (districtId != null)
              for (final i in BangladeshLocationData.upazilas(districtId))
                DropdownItem(value: i.id, label: i.bnName),
          ],
          enabled: districtId != null,
          onChanged: notifier.selectUpazila,
        ),
        const SizedBox(height: 10),
        _dropdown(
          hint: context.l10n.infoUnion,
          value: location.unionId,
          items: [
            if (upazilaId != null)
              for (final i in BangladeshLocationData.unions(upazilaId))
                DropdownItem(value: i.id, label: i.bnName),
          ],
          enabled: upazilaId != null,
          onChanged: notifier.selectUnion,
        ),
        const SizedBox(height: 10),
        NewPlotMouzaField(
          location: location,
          notifier: notifier,
          jlController: jlController,
        ),
      ],
    );
  }

  /// `key` বদলালে ড্রপডাউন নতুন করে বানায়, ফলে উপরের ধাপ বদলে নিচের ধাপ
  /// খালি হলে পুরোনো বাছাই আর দেখা যায় না।
  Widget _dropdown({
    required String hint,
    required String? value,
    required List<DropdownItem> items,
    required ValueChanged<String?> onChanged,
    bool enabled = true,
  }) {
    return NewPlotDropdownField(
      key: ValueKey('$hint-$value'),
      value: value,
      hint: hint,
      items: items,
      enabled: enabled,
      onChanged: onChanged,
    );
  }
}
