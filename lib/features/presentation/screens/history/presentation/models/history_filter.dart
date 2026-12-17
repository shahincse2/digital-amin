import 'package:digital_amin/core/l10n/app_l10n.dart';

enum HistoryFilter {
  all,
  linked,
  notLinked,
}

extension HistoryFilterExtension on HistoryFilter {
  String get label {
    switch (this) {
      case HistoryFilter.all:
        return appL10n.commonAll;

      case HistoryFilter.linked:
        return appL10n.historyFilterLinked;

      case HistoryFilter.notLinked:
        return appL10n.historyFilterNotLinked;
    }
  }
}