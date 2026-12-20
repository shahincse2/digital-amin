import 'package:digital_amin/core/storage/json_list_store.dart';

import '../../domain/entities/measurement_history.dart';
import '../../domain/repositories/measurement_history_repository.dart';
import '../history_json.dart';

/// হিসাবের ইতিহাস ফোনে সেভ রাখে। নতুন হিসাব তালিকার শুরুতে থাকে।
class MeasurementHistoryRepositoryImpl
    implements MeasurementHistoryRepository {
  MeasurementHistoryRepositoryImpl(this._store);

  final JsonListStore _store;

  List<MeasurementHistory>? _cache;

  List<MeasurementHistory> get _items =>
      _cache ??= _store.readAll(historyFromJson);

  Future<void> _save() => _store.writeAll(_items, historyToJson);

  @override
  Future<List<MeasurementHistory>> getHistory() async {
    return List.unmodifiable(_items);
  }

  @override
  Future<void> addHistory(MeasurementHistory history) async {
    _items
      ..removeWhere((item) => item.id == history.id)
      ..insert(0, history);
    await _save();
  }

  @override
  Future<void> toggleFavorite(String id) async {
    final index = _items.indexWhere((item) => item.id == id);
    if (index == -1) return;

    final item = _items[index];
    _items[index] = item.copyWith(isFavorite: !item.isFavorite);
    await _save();
  }

  @override
  Future<void> deleteHistory(String id) async {
    final before = _items.length;
    _items.removeWhere((item) => item.id == id);
    if (_items.length == before) return;
    await _save();
  }
}
