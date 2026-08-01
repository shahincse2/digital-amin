import 'package:flutter/material.dart';

import '../../../../../shared/widgets/widgets.dart';
import 'recent_record_tile.dart';

class RecentRecordsSection extends StatelessWidget {
  const RecentRecordsSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        AppSectionHeader(
          title: 'Recent Records',
          actionText: 'See All',
          onActionPressed: () {},
        ),

        const SizedBox(height: 16),

        RecentRecordTile(
          dagNumber: '152',
          area: '12.35',
          unit: 'Shotok',
          onTap: () {},
        ),

        const SizedBox(height: 12),

        RecentRecordTile(
          dagNumber: '98',
          area: '8.50',
          unit: 'Shotok',
          onTap: () {},
        ),
      ],
    );
  }
}