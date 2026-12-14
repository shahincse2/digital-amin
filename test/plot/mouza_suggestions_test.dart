import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/plot/domain/entities/plot.dart';
import 'package:digital_amin/features/presentation/screens/plot/presentation/utils/mouza_label.dart';
import 'package:digital_amin/features/presentation/screens/plot/presentation/utils/mouza_suggestions.dart';
import 'package:flutter_test/flutter_test.dart';

Plot _plot({
  required String mouza,
  required String jl,
  String union = 'আমঝুপি',
  DateTime? at,
}) {
  return Plot(
    id: '$mouza$jl${at?.millisecondsSinceEpoch}',
    division: 'খুলনা',
    district: 'মেহেরপুর',
    upazila: 'গাংনী',
    union: union,
    mouza: mouza,
    jlNumber: jl,
    dagNumber: '1',
    shotok: 1,
    measurementMethod: MeasurementMethod.feet,
    createdAt: at ?? DateTime(2026),
  );
}

void main() {
  group('MouzaSuggestions.from', () {
    test('একই মৌজা একবারই আসে, নতুন প্লটের জে.এল. নেয়', () {
      final list = MouzaSuggestions.from([
        _plot(mouza: 'আমঝুপি', jl: '10', at: DateTime(2025)),
        _plot(mouza: ' আমঝুপি ', jl: '11', at: DateTime(2026)),
      ]);
      expect(list, hasLength(1));
      expect(list.single.jlNumber, '11');
    });

    test('অন্য ইউনিয়নের মৌজা আসে না', () {
      final list = MouzaSuggestions.from(
        [
          _plot(mouza: 'ক', jl: '1'),
          _plot(mouza: 'খ', jl: '2', union: 'অন্য'),
        ],
        union: 'আমঝুপি',
      );
      expect(list.map((e) => e.name), ['ক']);
    });

    test('ফাঁকা মৌজা বাদ যায়', () {
      expect(MouzaSuggestions.from([_plot(mouza: ' ', jl: '1')]), isEmpty);
    });
  });

  group('filter / exact', () {
    final all = [
      const MouzaSuggestion(name: 'আমঝুপি', jlNumber: '10'),
      const MouzaSuggestion(name: 'বামনপাড়া', jlNumber: '12'),
    ];

    test('লেখা অনুযায়ী ছাঁকে', () {
      expect(MouzaSuggestions.filter(all, 'আম').single.jlNumber, '10');
      expect(MouzaSuggestions.filter(all, ''), hasLength(2));
    });

    test('হুবহু মিললে জে.এল. পাওয়া যায়', () {
      expect(MouzaSuggestions.exact(all, ' বামনপাড়া ')?.jlNumber, '12');
      expect(MouzaSuggestions.exact(all, 'বামন'), isNull);
    });
  });

  test('mouzaLabel: মৌজা দুইবার আসে না', () {
    expect(mouzaLabel('আমঝুপি'), 'মৌজা আমঝুপি');
    expect(mouzaLabel('আমঝুপি মৌজা'), 'আমঝুপি মৌজা');
  });
}
