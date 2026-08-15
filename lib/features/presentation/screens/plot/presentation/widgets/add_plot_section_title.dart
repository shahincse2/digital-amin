import 'package:flutter/material.dart';

class AddPlotSectionTitle extends StatelessWidget {
  const AddPlotSectionTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
    );
  }
}
