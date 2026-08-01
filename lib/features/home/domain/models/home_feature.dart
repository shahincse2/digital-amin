import 'package:flutter/material.dart';

class HomeFeature {
  const HomeFeature({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final VoidCallback onTap;
}