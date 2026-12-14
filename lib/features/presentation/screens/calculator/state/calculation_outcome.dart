import 'package:digital_amin/features/presentation/screens/calculator/models/calculation_result.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_measurement_section.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/history/domain/entities/measurement_history.dart';

/// "হিসাব করুন" চাপার ফল: সফল হলে ফলাফল, না হলে ব্যবহারকারীকে দেখানোর বার্তা।
sealed class CalculationOutcome {
  const CalculationOutcome();
}

final class CalculationSuccess extends CalculationOutcome {
  const CalculationSuccess({
    required this.method,
    required this.result,
    required this.sectionAreas,
    required this.section,
    required this.history,
  });

  final MeasurementMethod method;
  final CalculationResult result;

  /// প্রতিটি অংশের ক্ষেত্রফল (বর্গফুটে)।
  final List<double> sectionAreas;
  final LandMeasurementSection section;

  /// ইতিহাসে জমা রাখার রেকর্ড।
  final MeasurementHistory history;
}

final class CalculationFailure extends CalculationOutcome {
  const CalculationFailure(this.message);

  /// বাংলায় লেখা, ব্যবহারকারীকে সরাসরি দেখানোর মতো।
  final String message;
}
