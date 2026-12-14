import 'package:digital_amin/features/presentation/screens/calculator/models/calculation_result.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/measurement_method.dart';
import 'package:digital_amin/features/presentation/screens/plot/domain/entities/plot.dart';
import 'package:digital_amin/features/presentation/screens/plot/domain/repositories/plot_repository.dart';
import 'package:digital_amin/features/presentation/screens/plot/presentation/providers/plot_providers.dart';
import 'package:digital_amin/features/presentation/screens/plot/presentation/providers/plot_search_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeRepository implements PlotRepository {
  _FakeRepository(this.items);

  final List<Plot> items;

  @override
  Future<List<Plot>> getPlots() async => [...items];

  @override
  Future<void> addPlot(Plot plot) async => items.add(plot);

  @override
  Future<void> updatePlot(Plot plot) async {
    final index = items.indexWhere((item) => item.id == plot.id);
    items[index] = plot;
  }

  @override
  Future<void> deletePlot(String id) async {
    items.removeWhere((item) => item.id == id);
  }
}

Plot _plot(
  String id, {
  String dag = '1',
  String khatian = '',
  String jl = '10',
  String mouza = 'আমঝুপি',
  String owner = '',
  bool complete = true,
  int day = 1,
}) {
  return Plot(
    id: id,
    division: 'খুলনা',
    district: 'মেহেরপুর',
    upazila: 'গাংনী',
    union: 'আমঝুপি',
    mouza: mouza,
    jlNumber: jl,
    dagNumber: dag,
    khatianNumber: khatian,
    ownerName: owner,
    shotok: 1,
    measurementMethod: MeasurementMethod.feet,
    createdAt: DateTime(2026, 1, day),
    calculationResult: complete
        ? const CalculationResult(
            squareFeet: 435.6,
            bigha: 0.03,
            katha: 0.6,
            shotok: 1,
          )
        : null,
  );
}

ProviderContainer _container(List<Plot> initial) {
  final container = ProviderContainer(
    overrides: [
      plotRepositoryProvider.overrideWithValue(_FakeRepository([...initial])),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('লোডের পর নতুন প্লট আগে আসে', () async {
    final c = _container([_plot('a', day: 1), _plot('b', day: 5)]);
    final plots = await c.read(plotsProvider.future);
    expect(plots.map((p) => p.id), ['b', 'a']);
  });

  test('save: নতুন যোগ হয়, একই id হলে বদলায়', () async {
    final c = _container([_plot('a')]);
    await c.read(plotsProvider.future);
    final notifier = c.read(plotsProvider.notifier);

    await notifier.save(_plot('b', day: 3));
    expect(c.read(plotsProvider).value, hasLength(2));

    await notifier.save(_plot('b', day: 3, dag: '99'));
    final list = c.read(plotsProvider).value!;
    expect(list, hasLength(2));
    expect(list.first.dagNumber, '99');
  });

  test('delete প্লট সরায়', () async {
    final c = _container([_plot('a'), _plot('b', day: 2)]);
    await c.read(plotsProvider.future);
    await c.read(plotsProvider.notifier).delete('a');
    expect(c.read(plotsProvider).value!.map((p) => p.id), ['b']);
  });

  group('সার্চ', () {
    late ProviderContainer c;

    setUp(() async {
      c = _container([
        _plot('p5', dag: '5', jl: '56', day: 1),
        _plot('p85', dag: '85', khatian: '53', day: 2),
        _plot('own', dag: '7', owner: 'শাহিন আলম', day: 3),
      ]);
      await c.read(plotsProvider.future);
    });

    List<String> ids() => c.read(visiblePlotsProvider).map((p) => p.id).toList();

    test('"5" লিখলে "85" আসে না; বাংলা "৫"-ও একই', () {
      final search = c.read(plotSearchProvider.notifier);
      search.setField(PlotSearchField.dag);
      search.setQuery('5');
      expect(ids(), ['p5']);
      search.setQuery('৫');
      expect(ids(), ['p5']);
    });

    test('জে.এল. চিপে শুধু জে.এল. মেলে', () {
      final search = c.read(plotSearchProvider.notifier);
      search.setField(PlotSearchField.jl);
      search.setQuery('৫৬');
      expect(ids(), ['p5']);
    });

    test('মালিকের নামের অংশ মিললেই আসে', () {
      final search = c.read(plotSearchProvider.notifier);
      search.setField(PlotSearchField.owner);
      search.setQuery('শাহিন');
      expect(ids(), ['own']);
    });

    test('ক্লিয়ার করলে সব ফিরে আসে', () {
      final search = c.read(plotSearchProvider.notifier);
      search.setQuery('5');
      search.clearQuery();
      expect(ids(), hasLength(3));
    });
  });

  test('ফিল্টার ও সংখ্যা: যাচাইকৃত/অসম্পূর্ণ', () async {
    final c = _container([
      _plot('ok'),
      _plot('bad', complete: false, day: 2),
    ]);
    await c.read(plotsProvider.future);

    expect(c.read(plotCountProvider(PlotFilter.all)), 2);
    expect(c.read(plotCountProvider(PlotFilter.verified)), 1);
    expect(c.read(plotCountProvider(PlotFilter.incomplete)), 1);

    c.read(plotSearchProvider.notifier).setFilter(PlotFilter.incomplete);
    expect(c.read(visiblePlotsProvider).single.id, 'bad');
  });
}
