import 'package:digital_amin/core/storage/json_fields.dart';

import '../../converter/models/land_unit.dart';
import '../models/land_price_record.dart';

Map<String, dynamic> landPriceToJson(LandPriceRecord record) => {
  'id': record.id,
  'createdAt': record.createdAt.toUtc().toIso8601String(),
  'price': record.price,
  'priceUnit': record.priceUnit.name,
  'amount': record.amount,
  'amountUnit': record.amountUnit.name,
  'total': record.total,
};

LandPriceRecord landPriceFromJson(Map<String, dynamic> json) {
  return LandPriceRecord(
    id: json.reqString('id'),
    createdAt: json.reqDate('createdAt'),
    price: json.reqDouble('price'),
    priceUnit: LandUnit.values.byName(json.reqString('priceUnit')),
    amount: json.reqDouble('amount'),
    amountUnit: LandUnit.values.byName(json.reqString('amountUnit')),
    total: json.reqDouble('total'),
  );
}
