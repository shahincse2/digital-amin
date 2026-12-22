import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/target_area_unit.dart';
import 'package:digital_amin/features/presentation/screens/calculator/utils/fill_outcome.dart';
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

/// ক্যালকুলেটর স্ক্রিনের দেখানোর মতো অবস্থা: মাধ্যম, অংশের তালিকা ও "মোট জমি থেকে মাপ" মোড।
///
/// ইনপুট ঘরের লেখা এখানে নেই; সেগুলো ফর্মের নিজস্ব জিনিস।
@immutable
class CalculatorState {
  const CalculatorState({
    required this.method,
    required this.parts,
    this.fillMode = false,
    this.targetUnit = TargetAreaUnit.shotok,
    this.fillOutcome = FillOutcome.idle,
    this.resetCount = 0,
  });

  final MeasurementMethod method;
  final List<CalculatorPart> parts;

  /// `true` হলে "মোট জমি" দিয়ে বাকি মাপ বের করার মোড চালু।
  final bool fillMode;

  /// মোট জমি যে এককে লেখা হচ্ছে।
  final TargetAreaUnit targetUnit;

  /// "মোট জমি" মোডের সর্বশেষ ফল; মেলে না হলে স্ক্রিনে কারণ দেখানো হয়।
  final FillOutcome fillOutcome;

  /// "রিসেট" কতবার চাপা হয়েছে; বদলালে ঘরগুলো ফাঁকা হয়, কিন্তু বেছে নেওয়া মোড থাকে।
  final int resetCount;

  CalculatorState copyWith({
    MeasurementMethod? method,
    List<CalculatorPart>? parts,
    bool? fillMode,
    TargetAreaUnit? targetUnit,
    FillOutcome? fillOutcome,
    int? resetCount,
  }) {
    return CalculatorState(
      method: method ?? this.method,
      parts: parts ?? this.parts,
      fillMode: fillMode ?? this.fillMode,
      targetUnit: targetUnit ?? this.targetUnit,
      fillOutcome: fillOutcome ?? this.fillOutcome,
      resetCount: resetCount ?? this.resetCount,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is CalculatorState &&
      other.method == method &&
      other.fillMode == fillMode &&
      other.targetUnit == targetUnit &&
      other.fillOutcome == fillOutcome &&
      other.resetCount == resetCount &&
      listEquals(other.parts, parts);

  @override
  int get hashCode => Object.hash(
    method,
    fillMode,
    targetUnit,
    fillOutcome,
    resetCount,
    Object.hashAll(parts),
  );
}
