import 'package:digital_amin/core/storage/json_fields.dart';

import '../../converter/models/land_unit.dart';
import '../models/partition_record.dart';
import '../models/partition_shape.dart';
import '../models/partition_side.dart';
import '../models/quad_start.dart';

Map<String, dynamic> partitionToJson(PartitionRecord record) => {
  'id': record.id,
  'createdAt': record.createdAt.toUtc().toIso8601String(),
  'totalValue': record.totalValue,
  'totalUnit': record.totalUnit.name,
  'side': record.side.name,
  'fixedFeet': record.fixedFeet,
  'shape': record.shape.name,
  'sideAFeet': record.sideAFeet,
  'sideBFeet': record.sideBFeet,
  'sideCFeet': record.sideCFeet,
  'sideDFeet': record.sideDFeet,
  'diagonalFeet': record.diagonalFeet,
  'quadStart': record.quadStart.name,
  'quadFlip': record.quadFlip,
  'diagonalIsBd': record.diagonalIsBd,
  'shares': [
    for (final share in record.shares)
      {'value': share.value, 'unit': share.unit.name},
  ],
};

PartitionRecord partitionFromJson(Map<String, dynamic> json) {
  final rawShares = json['shares'];
  if (rawShares is! List) throw const FormatException('shares missing');

  return PartitionRecord(
    id: json.reqString('id'),
    createdAt: json.reqDate('createdAt'),
    totalValue: json.reqDouble('totalValue'),
    totalUnit: LandUnit.values.byName(json.reqString('totalUnit')),
    side: PartitionSide.values.byName(json.reqString('side')),
    fixedFeet: json['fixedFeet'] is num
        ? (json['fixedFeet'] as num).toDouble()
        : null,
    shape: _shape(json['shape']),
    sideAFeet: _optDouble(json['sideAFeet']),
    sideBFeet: _optDouble(json['sideBFeet']),
    sideCFeet: _optDouble(json['sideCFeet']),
    sideDFeet: _optDouble(json['sideDFeet']),
    diagonalFeet: _optDouble(json['diagonalFeet']),
    diagonalIsBd: json['diagonalIsBd'] == true,
    quadFlip: json['quadFlip'] == true,
    quadStart: QuadStart.fromName(
      json['quadStart'],
      legacyFromBc: json['quadFromBc'],
    ),
    shares: [
      for (final item in rawShares)
        if (item is Map<String, dynamic>)
          PartitionShareInput(
            item.reqDouble('value'),
            LandUnit.values.byName(item.reqString('unit')),
          ),
    ],
  );
}

double? _optDouble(Object? value) => value is num ? value.toDouble() : null;

/// পুরোনো সেভ-করা রেকর্ডে `shape` থাকে না; তখন আয়তক্ষেত্র।
PartitionShape _shape(Object? value) {
  for (final shape in PartitionShape.values) {
    if (shape.name == value) return shape;
  }
  return PartitionShape.rectangle;
}
