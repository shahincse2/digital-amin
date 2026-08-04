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
        'squareValue': 1500.5,
        'shatakValue': 5.54,
      },
      {
        'title': 'গুনিয়া স্কেল',
        'time': '১০:২০ এম',
        'squareValue': 2000.0,
        'shatakValue': 6.58,},
      {
        'title': 'নল',
        'time': '১০:২০ এম',
        'squareValue': 1852.59,
        'shatakValue': 6.58,
      },
      {
        'title': 'ফুট স্কেল',
        'time': '১০:২০ এম',
        'squareValue': 5000.548,
        'shatakValue': 16.58,
      },
      {
        'title': 'ফুট স্কেল',
        'time': '১০:২০ এম',
        'squareValue': 1500.5,
        'shatakValue': 5.54,
      },
      {
        'title': 'গুনিয়া স্কেল',
        'time': '১০:২০ এম',
        'squareValue': 2000.0,
        'shatakValue': 6.58,},
      {
        'title': 'নল',
        'time': '১০:২০ এম',
        'squareValue': 1852.59,
        'shatakValue': 6.58,
      },
      {
        'title': 'ফুট স্কেল',
        'time': '১০:২০ এম',
        'squareValue': 5000.548,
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
            squareValue: item['squareValue'] as double,
            shatakValue: item['shatakValue'] as double,
          ),
        );
      },
    );
  }
}