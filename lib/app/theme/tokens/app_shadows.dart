import 'package:flutter/material.dart';

abstract final class AppShadows {
  AppShadows._();

  static const List<BoxShadow> sm = [
    BoxShadow(
      color: Color(0x12000000),
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
  ];

  static const List<BoxShadow> md = [
    BoxShadow(
      color: Color(0x16000000),
      blurRadius: 16,
      offset: Offset(0, 6),
    ),
  ];
}