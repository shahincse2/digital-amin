import 'package:digital_amin/core/constants/land_constants.dart';
import 'package:digital_amin/core/l10n/app_l10n.dart';

import '../../calculator/models/measurement_method.dart';
import '../../calculator/models/measurement_value.dart';
import '../../calculator/utils/measurement_formatter.dart';
import '../models/work_step.dart';
import 'work_format.dart';

/// মাপের খাতা: নল/হাত/লিংক/ইঞ্চি সব ফুটে এনে যোগ করা।
/// মোট ফুট `MeasurementValue.toFeet`-এর সঙ্গে হুবহু মেলে।
/// সব ঘর ফাঁকা (শূন্য) হলে ফাঁকা তালিকা।
List<WorkStep> lengthWork({
  required MeasurementMethod method,
  required MeasurementValue value,
}) {
  if (value.isEmpty) return const [];

  final l10n = appL10n;
  const n = WorkFormat.number;
  final feet = l10n.measureFeet;
  final inch = l10n.measureInch;
  const perFoot = LandConstants.inchesPerFoot;

  // (লাইনের লেখা, ফুটে মান) — শূন্য ঘর বাদ।
  String times(double v, String name, double factor) =>
      '${n(v)} $name × ${n(factor)} = ${n(v * factor)} $feet';
  final parts = <(String, double)>[
    ...switch (method) {
      MeasurementMethod.feet => [
        if (value.primary != 0) ('${n(value.primary)} $feet', value.primary),
        if (value.secondary != 0)
          (
            '${n(value.secondary)} $inch ÷ ${n(perFoot)} = ${n(value.secondary / perFoot)} $feet',
            value.secondary / perFoot,
          ),
      ],
      MeasurementMethod.guniya => [
        if (value.primary != 0)
          (
            times(value.primary, l10n.measureLink, LandConstants.feetPerGuniya),
            value.primary * LandConstants.feetPerGuniya,
          ),
      ],
      MeasurementMethod.nol => [
        if (value.primary != 0)
          (
            times(value.primary, l10n.measureNol, LandConstants.feetPerNol),
            value.primary * LandConstants.feetPerNol,
          ),
        if (value.secondary != 0)
          (
            times(value.secondary, l10n.measureHat, LandConstants.feetPerHat),
            value.secondary * LandConstants.feetPerHat,
          ),
      ],
    },
    if (method != MeasurementMethod.feet && value.inch != 0)
      (
        '${n(value.inch)} $inch ÷ ${n(perFoot)} = ${n(value.inch / perFoot)} $feet',
        value.inch / perFoot,
      ),
  ];

  final total = value.toFeet(method);
  final facts = switch (method) {
    MeasurementMethod.feet => ['${n(1)} $feet = ${n(perFoot)} $inch'],
    MeasurementMethod.guniya => [
      '${n(1)} ${l10n.measureLink} = ${n(LandConstants.feetPerGuniya)} $feet',
      '${n(1)} $feet = ${n(perFoot)} $inch',
    ],
    MeasurementMethod.nol => [
      '${n(1)} ${l10n.measureNol} = ${n(LandConstants.hatPerNol)} ${l10n.measureHat} × ${n(LandConstants.feetPerHat)} = ${n(LandConstants.feetPerNol)} $feet',
      '${n(1)} ${l10n.measureHat} = ${n(LandConstants.feetPerHat * perFoot)} $inch = ${n(LandConstants.feetPerHat)} $feet',
    ],
  };

  return WorkFormat.numbered([
    WorkStep(
      title: l10n.guideLenStep1,
      lines: [
        for (final fact in facts) WorkLine(fact),
        for (final part in parts) WorkLine(part.$1),
      ],
    ),
    WorkStep(
      title: l10n.guideLenStep2,
      lines: [
        WorkLine(
          parts.length > 1
              ? '${parts.map((p) => n(p.$2)).join(' + ')} = ${n(total)} $feet'
              : '${n(total)} $feet',
        ),
      ],
    ),
    WorkStep(
      title: l10n.guideLenStep3,
      lines: [
        WorkLine(
          '${n(total)} $feet = ${MeasurementFormatter.feetAndInch(total)}',
          isResult: true,
        ),
      ],
    ),
  ], lastIsAnswer: false);
}
