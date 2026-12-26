import 'package:digital_amin/core/clock/clock_provider.dart';
import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/settings/settings_provider.dart';
import 'package:digital_amin/core/utils/number_parser.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../converter/models/land_unit.dart';
import '../models/land_price_record.dart';
import '../models/land_price_result.dart';
import '../services/land_price_service.dart';
import 'land_price_history_provider.dart';

/// দাম যেসব এককে দেওয়া যায় (চিপের ক্রম)।
const List<LandUnit> landPriceUnits = [
  LandUnit.bigha,
  LandUnit.shotok,
  LandUnit.katha,
  LandUnit.acre,
  LandUnit.squareFeet,
];

/// জমির মূল্য ট্যাবের অবস্থা।
class LandPriceState {
  const LandPriceState({
    this.priceUnit = LandUnit.shotok,
    this.amountUnit = LandUnit.shotok,
    this.priceInput = '',
    this.amountInput = '',
    this.result,
    this.error,
    this.isSaved = false,
  });

  final LandUnit priceUnit;
  final LandUnit amountUnit;
  final String priceInput;
  final String amountInput;
  final LandPriceResult? result;
  final String? error;

  /// এই হিসাব ইতিহাসে সেভ হয়েছে কি না (কিছু বদলালে আবার false)।
  final bool isSaved;
}

class LandPriceNotifier extends Notifier<LandPriceState> {
  /// সেটিংসে বিঘা/কানির সংজ্ঞা বদলালে লেখা যেমন আছে তেমন রেখে ফল নতুন করে হয়।
  @override
  LandPriceState build() {
    ref.listen(landUnitSystemProvider, (_, _) => state = _compute(state));
    return const LandPriceState();
  }

  void updatePrice(String value) =>
      state = _compute(_copy(state, priceInput: value));

  void updateAmount(String value) =>
      state = _compute(_copy(state, amountInput: value));

  void selectPriceUnit(LandUnit unit) =>
      state = _compute(_copy(state, priceUnit: unit));

  void selectAmountUnit(LandUnit unit) =>
      state = _compute(_copy(state, amountUnit: unit));

  /// হিসাবটা ইতিহাসে রাখে। সেভ হলে true।
  Future<bool> save() async {
    final current = state;
    final result = current.result;
    final price = NumberParser.tryParse(current.priceInput);
    final amount = NumberParser.tryParse(current.amountInput);
    if (result == null || price == null || amount == null) return false;

    final now = ref.read(clockProvider)();
    await ref
        .read(landPriceHistoryProvider.notifier)
        .add(
          LandPriceRecord(
            id: now.microsecondsSinceEpoch.toString(),
            createdAt: now,
            price: price,
            priceUnit: current.priceUnit,
            amount: amount,
            amountUnit: current.amountUnit,
            total: result.total,
          ),
        );

    state = _copy(state, isSaved: true, keepResult: true);
    return true;
  }

  LandPriceState _copy(
    LandPriceState s, {
    LandUnit? priceUnit,
    LandUnit? amountUnit,
    String? priceInput,
    String? amountInput,
    bool isSaved = false,
    bool keepResult = false,
  }) {
    return LandPriceState(
      priceUnit: priceUnit ?? s.priceUnit,
      amountUnit: amountUnit ?? s.amountUnit,
      priceInput: priceInput ?? s.priceInput,
      amountInput: amountInput ?? s.amountInput,
      result: keepResult ? s.result : null,
      isSaved: isSaved,
    );
  }

  LandPriceState _compute(LandPriceState s) {
    final priceText = s.priceInput.trim();
    final amountText = s.amountInput.trim();
    if (priceText.isEmpty || amountText.isEmpty) return _copy(s);

    final price = NumberParser.tryParse(priceText);
    final amount = NumberParser.tryParse(amountText);
    if (price == null || amount == null) {
      return _failure(s, appL10n.converterErrorInvalid);
    }
    if (price < 0 || amount < 0) {
      return _failure(s, appL10n.converterErrorNegative);
    }

    try {
      final result = LandPriceService(units: ref.read(landUnitSystemProvider))
          .calculate(
            price: price,
            priceUnit: s.priceUnit,
            amount: amount,
            amountUnit: s.amountUnit,
          );
      return LandPriceState(
        priceUnit: s.priceUnit,
        amountUnit: s.amountUnit,
        priceInput: s.priceInput,
        amountInput: s.amountInput,
        result: result,
      );
    } on ArgumentError {
      return _failure(s, appL10n.converterErrorFailed);
    }
  }

  LandPriceState _failure(LandPriceState s, String message) {
    return LandPriceState(
      priceUnit: s.priceUnit,
      amountUnit: s.amountUnit,
      priceInput: s.priceInput,
      amountInput: s.amountInput,
      error: message,
    );
  }
}

final landPriceProvider = NotifierProvider<LandPriceNotifier, LandPriceState>(
  LandPriceNotifier.new,
);
