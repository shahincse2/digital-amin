import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/plot.dart';
import '../utils/plot_detail_text.dart';
import 'plot_detail_section.dart';

/// প্রশাসনিক অবস্থান: বিভাগ থেকে জে এল নাম্বার পর্যন্ত।
class PlotAdministrativeInfo extends StatelessWidget {
  const PlotAdministrativeInfo({super.key, required this.plot});

  final Plot plot;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PlotInfoRow(
          label: context.l10n.infoDivision,
          value: plot.division,
          icon: Icons.map_outlined,
        ),
        const PlotDetailDivider(),
        PlotInfoRow(
          label: context.l10n.infoDistrict,
          value: plot.district,
          icon: Icons.location_city_outlined,
        ),
        const PlotDetailDivider(),
        PlotInfoRow(
          label: context.l10n.infoUpazila,
          value: plot.upazila,
          icon: Icons.apartment_outlined,
        ),
        const PlotDetailDivider(),
        PlotInfoRow(
          label: context.l10n.infoUnion,
          value: plot.union,
          icon: Icons.account_balance_outlined,
        ),
        const PlotDetailDivider(),
        PlotInfoRow(
          label: context.l10n.infoMouza,
          value: PlotDetailText.optional(plot.mouza),
          icon: Icons.home_work_outlined,
        ),
        const PlotDetailDivider(),
        PlotInfoRow(
          label: context.l10n.infoJl,
          value: PlotDetailText.optional(plot.jlNumber),
          icon: Icons.tag_outlined,
        ),
      ],
    );
  }
}

/// চৌহদ্দি: চার দিকে কী আছে।
class PlotBoundaryInfo extends StatelessWidget {
  const PlotBoundaryInfo({super.key, required this.plot});

  final Plot plot;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final b = plot.boundaries;
    final rows = [
      (l10n.boundaryNorth, b.north, Icons.north),
      (l10n.boundarySouth, b.south, Icons.south),
      (l10n.boundaryEast, b.east, Icons.east),
      (l10n.boundaryWest, b.west, Icons.west),
    ];

    return Column(
      children: [
        for (var i = 0; i < rows.length; i++) ...[
          if (i > 0) const PlotDetailDivider(),
          PlotInfoRow(
            label: rows[i].$1,
            value: PlotDetailText.optional(rows[i].$2),
            icon: rows[i].$3,
          ),
        ],
      ],
    );
  }
}

/// প্লট পরিচিতি: দাগ, খতিয়ান, মালিক।
class PlotIdentityInfo extends StatelessWidget {
  const PlotIdentityInfo({super.key, required this.plot});

  final Plot plot;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PlotInfoRow(
          label: context.l10n.infoDag,
          value: PlotDetailText.optional(plot.dagNumber),
          icon: Icons.pin_drop_outlined,
        ),
        const PlotDetailDivider(),
        PlotInfoRow(
          label: context.l10n.infoKhatian,
          value: PlotDetailText.optional(plot.khatianNumber),
          icon: Icons.description_outlined,
        ),
        const PlotDetailDivider(),
        PlotInfoRow(
          label: context.l10n.infoOwner,
          value: PlotDetailText.optional(plot.ownerName),
          icon: Icons.person_outline,
        ),
      ],
    );
  }
}
