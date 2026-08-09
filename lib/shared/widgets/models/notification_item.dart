import 'package:flutter/material.dart';

class NotificationItem {
  final IconData icon;
  final String mode;
  final String title;

  const NotificationItem({
    required this.icon,
    required this.mode,
    required this.title,
    required bool isOnline,
  });
}