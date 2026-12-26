import 'package:flutter_riverpod/flutter_riverpod.dart';

/// "রূপান্তর" ট্যাবের ভেতরের দুটি অংশ।
enum ConverterMode { convert, price }

/// কোন অংশ খোলা আছে। হোমের "জমির মূল্য" বাটন এটাকে [ConverterMode.price] করে।
class ConverterModeNotifier extends Notifier<ConverterMode> {
  @override
  ConverterMode build() => ConverterMode.convert;

  void select(ConverterMode mode) => state = mode;
}

final converterModeProvider =
    NotifierProvider<ConverterModeNotifier, ConverterMode>(
      ConverterModeNotifier.new,
    );
