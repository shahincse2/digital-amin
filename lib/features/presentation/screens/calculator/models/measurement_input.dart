import 'package:flutter/material.dart';

class MeasurementInput {
  MeasurementInput({
    String value = '',
  }) : controller = TextEditingController(
    text: value,
  );

  final TextEditingController controller;

  String get value => controller.text;

  void dispose() {
    controller.dispose();
  }
}