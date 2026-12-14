import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:flutter/foundation.dart';

/// ক্যালকুলেটরের একটি "জমির অংশ"। [id] দিয়ে অংশটি চেনা যায়।
@immutable
class CalculatorPart {
  const CalculatorPart({required this.id, required this.shape});

  final int id;
  final LandShape shape;

  CalculatorPart copyWith({LandShape? shape}) {
    return CalculatorPart(id: id, shape: shape ?? this.shape);
  }

  @override
  bool operator ==(Object other) =>
      other is CalculatorPart && other.id == id && other.shape == shape;

  @override
  int get hashCode => Object.hash(id, shape);
}

/// ক্যালকুলেটর স্ক্রিনের দেখানোর মতো অবস্থা: মাধ্যম ও অংশের তালিকা।
///
/// ইনপুট ঘরের লেখা এখানে নেই; সেগুলো ফর্মের নিজস্ব জিনিস।
@immutable
class CalculatorState {
  const CalculatorState({required this.method, required this.parts});

  final MeasurementMethod method;
  final List<CalculatorPart> parts;

  CalculatorState copyWith({
    MeasurementMethod? method,
    List<CalculatorPart>? parts,
  }) {
    return CalculatorState(
      method: method ?? this.method,
      parts: parts ?? this.parts,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is CalculatorState &&
      other.method == method &&
      listEquals(other.parts, parts);

  @override
  int get hashCode => Object.hash(method, Object.hashAll(parts));
}
