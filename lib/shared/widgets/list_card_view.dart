import 'package:flutter/material.dart';

import 'list_card.dart';

class ListCardView extends StatelessWidget {
  const ListCardView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> recentRecords = [
      {
        'title': 'ফুট স্কেল',
        'time': '১০:২০ এম',
        'dagNumber': 15,
        'shatakValue': 5.54,
      },
      {
        'title': 'গুনিয়া স্কেল',
        'time': '১০:২০ এম',
        'dagNumber': 21,
        'shatakValue': 6.58,},
      {
        'title': 'নল',
        'time': '১০:২০ এম',
        'dagNumber': 18,
        'shatakValue': 6.58,
      },
      {
        'title': 'ফুট স্কেল',
        'time': '১০:২০ এম',
        'dagNumber': 51,
        'shatakValue': 16.58,
      },
      {
        'title': 'ফুট স্কেল',
        'time': '১০:২০ এম',
        'dagNumber': 150,
        'shatakValue': 5.54,
      },
      {
        'title': 'গুনিয়া স্কেল',
        'time': '১০:২০ এম',
        'dagNumber': 200,
        'shatakValue': 6.58,},
      {
        'title': 'নল',
        'time': '১০:২০ এম',
        'dagNumber': 185,
        'shatakValue': 6.58,
      },
      {
        'title': 'ফুট স্কেল',
        'time': '১০:২০ এম',
        'dagNumber': 50,
        'shatakValue': 16.58,
      },

    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: recentRecords.length,
      itemBuilder: (context, index) {
        final item = recentRecords[index];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: ListCard(
            title: item['title'] as String,
            time: item['time'] as String,
            dagNumber: item['dagNumber'],
            shatakValue: item['shatakValue'] as double,
          ),
        );
      },
    );
  }
}