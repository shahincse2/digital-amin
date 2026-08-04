import 'package:flutter/material.dart';

class MenuItem {
  final IconData leading;
  final String title;
  final VoidCallback onTap;

  MenuItem({required this.leading, required this.title, required this.onTap});
}
