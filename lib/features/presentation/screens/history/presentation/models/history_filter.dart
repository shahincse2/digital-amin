enum HistoryFilter {
  all,
  linked,
  notLinked,
}

extension HistoryFilterExtension on HistoryFilter {
  String get label {
    switch (this) {
      case HistoryFilter.all:
        return 'সব';

      case HistoryFilter.linked:
        return 'যুক্ত';

      case HistoryFilter.notLinked:
        return 'যুক্ত করা হয়নি';
    }
  }
}