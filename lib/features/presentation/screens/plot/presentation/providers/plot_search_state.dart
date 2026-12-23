import 'package:digital_amin/core/utils/number_parser.dart';

import '../../domain/entities/plot.dart';

/// সব / যাচাইকৃত / অসম্পূর্ণ।
enum PlotFilter { all, complete, incomplete }

/// সার্চ কোন তথ্যে হবে।
enum PlotSearchField { all, dag, khatian, jl, mouza, owner }

/// সার্চ ঘর, চিপ ও ফিল্টারের বর্তমান অবস্থা।
class PlotSearchState {
  const PlotSearchState({
    this.query = '',
    this.field = PlotSearchField.all,
    this.filter = PlotFilter.all,
  });

  final String query;
  final PlotSearchField field;
  final PlotFilter filter;

  /// সার্চ বা ফিল্টার চালু থাকলে `true`।
  bool get isActive => query.trim().isNotEmpty || filter != PlotFilter.all;

  PlotSearchState copyWith({
    String? query,
    PlotSearchField? field,
    PlotFilter? filter,
  }) {
    return PlotSearchState(
      query: query ?? this.query,
      field: field ?? this.field,
      filter: filter ?? this.filter,
    );
  }
}

/// প্লটের তালিকা ছাঁকা ও গোনার নিয়ম (শুধু Dart, UI ছাড়া)।
abstract final class PlotQuery {
  /// হিসাব হয়েছে এবং মৌজা, জে.এল., দাগ, খতিয়ান ও মালিকের নাম সব দেওয়া আছে
  /// (ইউনিয়ন পর্যন্ত ঠিকানা ও দাগ সেভের সময়ই লাগে)।
  static bool isComplete(Plot plot) {
    return plot.calculationResult != null &&
        plot.division.trim().isNotEmpty &&
        plot.district.trim().isNotEmpty &&
        plot.upazila.trim().isNotEmpty &&
        plot.union.trim().isNotEmpty &&
        plot.mouza.trim().isNotEmpty &&
        plot.jlNumber.trim().isNotEmpty &&
        plot.dagNumber.trim().isNotEmpty &&
        (plot.khatianNumber ?? '').trim().isNotEmpty &&
        (plot.ownerName ?? '').trim().isNotEmpty;
  }

  /// [state] অনুযায়ী ছেঁকে নতুন প্লট আগে রেখে সাজায়।
  static List<Plot> apply(List<Plot> plots, PlotSearchState state) {
    final query = _normalize(state.query);

    final result = plots.where((plot) {
      final matchesQuery = query.isEmpty || matches(plot, query, state.field);
      return matchesQuery && _passes(plot, state.filter);
    }).toList()..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return result;
  }

  /// ফিল্টার বাটনের পাশের সংখ্যা (সার্চ বাদে)।
  static int countOf(List<Plot> plots, PlotFilter filter) {
    return plots.where((plot) => _passes(plot, filter)).length;
  }

  /// [query] (আগে [_normalize] করা) প্লটের নির্বাচিত তথ্যে মেলে কিনা।
  ///
  /// দাগ/খতিয়ান/জে.এল. হুবহু মিলতে হবে ("5" লিখলে "85" আসবে না;
  /// দাগে "5" লিখলে "5/1" আসে);
  /// মৌজা ও মালিকের নামে যেকোনো অংশ মিললেই হবে।
  static bool matches(Plot plot, String query, PlotSearchField field) {
    bool exact(String? value) => _normalize(value ?? '') == query;
    bool part(String? value) => _normalize(value ?? '').contains(query);
    // দাগ/খতিয়ানে "১২৩" খুঁজলে "১২৩/৪৫"-ও আসে; কিন্তু "১২" লিখলে "১২৩" আসে না।
    bool serial(String? value) {
      final text = _normalize(value ?? '');
      return text == query || text.split('/').first == query;
    }

    return switch (field) {
      PlotSearchField.dag => serial(plot.dagNumber),
      PlotSearchField.khatian => serial(plot.khatianNumber),
      PlotSearchField.jl => exact(plot.jlNumber),
      PlotSearchField.mouza => part(plot.mouza),
      PlotSearchField.owner => part(plot.ownerName),
      PlotSearchField.all =>
        RegExp(r'^[0-9]+(/[0-9]+)?$').hasMatch(query)
            ? serial(plot.dagNumber) ||
                  serial(plot.khatianNumber) ||
                  exact(plot.jlNumber)
            : part(plot.mouza) || part(plot.ownerName),
    };
  }

  static bool _passes(Plot plot, PlotFilter filter) {
    return switch (filter) {
      PlotFilter.all => true,
      PlotFilter.complete => isComplete(plot),
      PlotFilter.incomplete => !isComplete(plot),
    };
  }

  /// বাংলা/ইংরেজি/আরবি অঙ্ক একই ধরনে এনে তুলনার জন্য।
  static String _normalize(String text) =>
      NumberParser.normalize(text).toLowerCase();
}
