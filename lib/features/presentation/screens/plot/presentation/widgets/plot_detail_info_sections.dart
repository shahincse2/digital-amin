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
          label: 'বিভাগ',
          value: plot.division,
          icon: Icons.map_outlined,
        ),
        const PlotDetailDivider(),
        PlotInfoRow(
          label: 'জেলা',
          value: plot.district,
          icon: Icons.location_city_outlined,
        ),
        const PlotDetailDivider(),
        PlotInfoRow(
          label: 'উপজেলা',
          value: plot.upazila,
          icon: Icons.apartment_outlined,
        ),
        const PlotDetailDivider(),
        PlotInfoRow(
          label: 'ইউনিয়ন',
          value: plot.union,
          icon: Icons.account_balance_outlined,
        ),
        const PlotDetailDivider(),
        PlotInfoRow(
          label: 'মৌজা / গ্রাম',
          value: plot.mouza,
          icon: Icons.home_work_outlined,
        ),
        const PlotDetailDivider(),
        PlotInfoRow(
          label: 'জে এল নাম্বার',
          value: plot.jlNumber,
          icon: Icons.tag_outlined,
        ),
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
          label: 'দাগ নাম্বার',
          value: plot.dagNumber,
          icon: Icons.pin_drop_outlined,
        ),
        const PlotDetailDivider(),
        PlotInfoRow(
          label: 'খতিয়ান নাম্বার',
          value: PlotDetailText.optional(plot.khatianNumber),
          icon: Icons.description_outlined,
        ),
        const PlotDetailDivider(),
        PlotInfoRow(
          label: 'মালিকের নাম',
          value: PlotDetailText.optional(plot.ownerName),
          icon: Icons.person_outline,
        ),
      ],
    );
  }
}
