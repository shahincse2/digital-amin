import 'package:digital_amin/core/storage/json_fields.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_measurement_section.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape_measurement.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_input.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_input_group.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_value.dart';

/// পুরোনো মডেল প্রথম অংশের দৈর্ঘ্য ও প্রস্থ আলাদা করে চায়।
typedef LegacyInputs = ({
  List<MeasurementInput> length,
  List<MeasurementInput> width,
});

// ---------------------------------------------------------------
// সেভ (মডেল → JSON)
// ---------------------------------------------------------------

Map<String, dynamic> sectionToJson(LandMeasurementSection section) => {
      'parts': [for (final part in section.parts) _partToJson(part)],
    };

List<Map<String, dynamic>> inputsToJson(List<MeasurementInput> inputs) => [
      for (final input in inputs) _safeValue(input).toJson(),
    ];

Map<String, dynamic> _partToJson(LandShapeMeasurement part) => {
      'shape': part.shape.name,
      'groups': [
        for (final group in part.groups)
          {'title': group.title, 'inputs': inputsToJson(group.inputs)},
      ],
    };

/// হিসাব সফল হওয়ার পরই সেভ হয়, তাই লেখা সাধারণত ঠিক থাকে।
/// তবু ভুল লেখা থাকলে অ্যাপ না থামিয়ে ফাঁকা মান সেভ করা হয়।
MeasurementValue _safeValue(MeasurementInput input) {
  try {
    return input.toValue();
  } on FormatException {
    return const MeasurementValue();
  }
}

// ---------------------------------------------------------------
// লোড (JSON → মডেল)
// ---------------------------------------------------------------

LandMeasurementSection sectionFromJson(Map<String, dynamic> json) {
  final parts = json['parts'];
  if (parts is! List<dynamic>) {
    throw const FormatException('"parts" list is missing.');
  }
  return LandMeasurementSection(
    parts: [for (final part in parts) _partFromJson(_asMap(part))],
  );
}

LandMeasurementSection? optionalSectionFromJson(Map<String, dynamic> json) {
  final section = json.optMap('section');
  return section == null ? null : sectionFromJson(section);
}

List<MeasurementInput> inputsFromJson(Object? json) {
  if (json is! List<dynamic>) return <MeasurementInput>[];
  return [
    for (final item in json)
      inputFromValue(MeasurementValue.fromJson(_asMap(item))),
  ];
}

/// সংখ্যা থেকে UI-র ইনপুট ঘর বানায় (০ হলে ঘর ফাঁকা থাকে)।
MeasurementInput inputFromValue(MeasurementValue value) {
  return MeasurementInput()
    ..primaryController.text = _text(value.primary)
    ..secondaryController.text = _text(value.secondary)
    ..inchController.text = _text(value.inch);
}

/// section থাকলে তার প্রথম অংশ থেকে, না থাকলে সেভ করা
/// `length`/`width` থেকে পুরোনো দৈর্ঘ্য-প্রস্থ তালিকা বানায়।
LegacyInputs legacyInputsOf(
  Map<String, dynamic> json,
  LandMeasurementSection? section,
) {
  if (section != null && section.isNotEmpty) {
    final groups = section.parts.first.groups;
    return (
      length: groups.isNotEmpty
          ? List<MeasurementInput>.from(groups[0].inputs)
          : <MeasurementInput>[],
      width: groups.length > 1
          ? List<MeasurementInput>.from(groups[1].inputs)
          : <MeasurementInput>[],
    );
  }
  return (
    length: inputsFromJson(json['length']),
    width: inputsFromJson(json['width']),
  );
}

/// section না থাকলে পুরোনো দৈর্ঘ্য-প্রস্থ সেভের জন্য JSON ঘর।
Map<String, dynamic> legacyInputsToJson({
  required LandMeasurementSection? section,
  required List<MeasurementInput> length,
  required List<MeasurementInput> width,
}) {
  if (section != null) return {'section': sectionToJson(section)};
  return {'length': inputsToJson(length), 'width': inputsToJson(width)};
}

LandShapeMeasurement _partFromJson(Map<String, dynamic> json) {
  final groups = json['groups'];
  if (groups is! List<dynamic>) {
    throw const FormatException('"groups" list is missing.');
  }
  return LandShapeMeasurement(
    shape: LandShape.values.byName(json.reqString('shape')),
    groups: [
      for (final group in groups)
        MeasurementInputGroup(
          title: _asMap(group).reqString('title'),
          inputs: inputsFromJson(_asMap(group)['inputs']),
        ),
    ],
  );
}

Map<String, dynamic> _asMap(Object? value) {
  if (value is Map<String, dynamic>) return value;
  throw const FormatException('A map was expected.');
}

String _text(double value) {
  if (value == 0) return '';
  return value == value.roundToDouble()
      ? value.round().toString()
      : value.toString();
}
