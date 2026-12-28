import 'package:digital_amin/core/storage/json_fields.dart';

import '../../converter/models/land_unit.dart';
import '../models/partition_record.dart';
import '../models/partition_side.dart';

Map<String, dynamic> partitionToJson(PartitionRecord record) => {
  'id': record.id,
  'createdAt': record.createdAt.toUtc().toIso8601String(),
  'totalValue': record.totalValue,
  'totalUnit': record.totalUnit.name,
  'side': record.side.name,
  'fixedFeet': record.fixedFeet,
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
