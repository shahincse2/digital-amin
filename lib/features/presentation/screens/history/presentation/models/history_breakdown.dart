import 'package:digital_amin/core/constants/land_constants.dart';
import 'package:digital_amin/core/constants/land_unit_system.dart';

import '../../../calculator/models/calculation_result.dart';
import '../../../calculator/models/land_shape.dart';
import '../../../calculator/models/land_shape_measurement.dart';
import '../../../calculator/services/land_calculation_service.dart';
import '../../domain/entities/measurement_history.dart';

/// সেভ করা একটি হিসাবের ভাগ-ভাগ ফল (UI ছাড়া, তাই টেস্ট করা যায়)।
///
/// সেভ করা মাপ থেকে আবার হিসাব করে অংশগুলোর ক্ষেত্রফল ও মোট ফল বের করে।
/// খুব পুরোনো বা নষ্ট রেকর্ডে মাপ পড়া না গেলে [parts] ফাঁকা থাকে, আর [result] আসে
/// সেভ করা শতক থেকে।
class HistoryBreakdown {
  const HistoryBreakdown({
    required this.result,
    this.parts = const [],
    this.areas = const [],
    this.triangleAreas = const [],
  });

  /// মোট ফল (বর্গফুট, বিঘা, কাঠা, শতক)।
  final CalculationResult result;

  /// অংশগুলোর মাপ।
  final List<LandShapeMeasurement> parts;

  /// প্রতিটি অংশের ক্ষেত্রফল (বর্গফুট), [parts]-এর ক্রমে।
  final List<double> areas;

  /// প্রতিটি অংশের ত্রিভুজ-ভাগ (অনিয়মিত জমিতে একাধিক ত্রিভুজ থাকলে; নইলে ফাঁকা)।
  final List<List<double>> triangleAreas;

  bool get hasParts => parts.isNotEmpty;

  factory HistoryBreakdown.of(MeasurementHistory item, LandUnitSystem units) {
    final service = LandCalculationService(units: units);
    final section = item.measurementSection;

    if (section != null && section.isNotEmpty) {
      try {
        final parts = section.parts;
        final areas = [
          for (final part in parts)
            service.calculateShapeArea(measurement: part, method: item.method),
        ];
        return HistoryBreakdown(
          result: service.calculateAll(
            measurements: parts,
            method: item.method,
          ),
          parts: parts,
          areas: areas,
          triangleAreas: [
            for (final part in parts) _triangles(service, part, item),
          ],
        );
      } on FormatException {
        // নিচের সেভ করা শতক থেকে ফল দেওয়া হবে।
      } on ArgumentError {
        // একই।
      }
    }

    final squareFeet = item.shotok * LandConstants.squareFeetPerShotok;
    return HistoryBreakdown(
      result: CalculationResult(
        squareFeet: squareFeet,
        bigha: squareFeet / units.squareFeetPerBigha,
        katha: squareFeet / units.squareFeetPerKatha,
        shotok: item.shotok,
      ),
    );
  }

  static List<double> _triangles(
    LandCalculationService service,
    LandShapeMeasurement part,
    MeasurementHistory item,
  ) {
    if (part.shape != LandShape.polygon) return const [];
    final areas = service.polygonTriangleAreas(
      measurement: part,
      method: item.method,
    );
    return areas.length > 1 ? areas : const [];
  }
}
