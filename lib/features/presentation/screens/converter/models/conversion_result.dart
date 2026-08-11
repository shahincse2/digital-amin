import 'land_unit.dart';

class ConversionResult {
  const ConversionResult({
    required this.unit,
    required this.value,
  });

  final LandUnit unit;
  final double value;
}