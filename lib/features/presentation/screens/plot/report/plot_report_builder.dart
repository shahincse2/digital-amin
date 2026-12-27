import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/shared/utils/number_formatter.dart';

import '../../amin_profile/models/amin_profile.dart';
import '../../calculator/models/group_title.dart';
import '../../calculator/models/measurement_input.dart';
import '../../calculator/models/measurement_method.dart';
import '../../calculator/models/measurement_value.dart';
import '../../calculator/utils/measurement_entry_text.dart';
import '../domain/entities/plot.dart';
import '../presentation/utils/plot_detail_text.dart';
import '../presentation/widgets/plot_input_section.dart';
import 'plot_report.dart';

/// প্লট ও আমিনের তথ্য থেকে রিপোর্টের লেখা বানায় (বিস্তারিত পাতার মতো একই তথ্য)।
abstract final class PlotReportBuilder {
  static PlotReport build(Plot plot, AminProfile profile, DateTime now) {
    final l10n = appL10n;
    final date = '${now.day}/${now.month}/${now.year}'.localized;

    return PlotReport(
      title: l10n.reportTitle,
      generatedOn: l10n.reportDate(date),
      letterhead: profile.isEmpty ? null : _letterhead(profile),
      owner: ReportRow(l10n.infoOwner, PlotDetailText.optional(plot.ownerName)),
      highlights: _highlights(plot),
      sections: [
        _admin(plot),
        if (!plot.boundaries.isEmpty) _boundaries(plot),
        _measurement(plot),
        _result(plot),
      ],
      disclaimer: l10n.shareDisclaimer,
      appIntro: l10n.reportAppIntro,
    );
  }

  static List<ReportHighlight> _highlights(Plot plot) {
    final l10n = appL10n;
    final result = plot.calculationResult;

    return [
      ReportHighlight(l10n.infoDag, _serial(plot.dagNumber)),
      ReportHighlight(
        l10n.reportAmount,
        result == null ? '-' : NumberFormatter.shotok(result.shotok),
        unit: result == null ? '' : l10n.summaryShotok,
      ),
      ReportHighlight(l10n.infoKhatian, _serial(plot.khatianNumber)),
    ];
  }

  static ReportSection _admin(Plot plot) {
    final l10n = appL10n;
    return ReportSection(l10n.plotSectionAdmin, [
      ReportRow(l10n.infoDivision, plot.division),
      ReportRow(l10n.infoDistrict, plot.district),
      ReportRow(l10n.infoUpazila, plot.upazila),
      ReportRow(l10n.infoUnion, plot.union),
      ReportRow(l10n.infoMouza, PlotDetailText.optional(plot.mouza)),
      ReportRow(l10n.infoJl, _serial(plot.jlNumber)),
    ]);
  }

  static ReportSection _boundaries(Plot plot) {
    final l10n = appL10n;
    final b = plot.boundaries;
    return ReportSection(l10n.plotSectionBoundaries, [
      ReportRow(l10n.boundaryNorth, PlotDetailText.optional(b.north)),
      ReportRow(l10n.boundarySouth, PlotDetailText.optional(b.south)),
      ReportRow(l10n.boundaryEast, PlotDetailText.optional(b.east)),
      ReportRow(l10n.boundaryWest, PlotDetailText.optional(b.west)),
    ]);
  }

  /// দাগ, খতিয়ান ও জে.এল.: না থাকলে "দেওয়া হয়নি", থাকলে ভাষা অনুযায়ী অঙ্কে।
  static String _serial(String? value) {
    final text = PlotDetailText.optional(value);
    return value == null || value.trim().isEmpty ? text : text.localized;
  }

  static ReportSection _result(Plot plot) {
    final l10n = appL10n;
    final result = plot.calculationResult;
    if (result == null) {
      return ReportSection(l10n.resultTitle, [
        ReportRow(l10n.plotResultMissing, '-'),
      ]);
    }

    String number(double value) => PlotDetailText.number(value).localized;

    return ReportSection(l10n.resultTitle, [
      ReportRow(l10n.unitSquareFeet, number(result.squareFeet)),
      ReportRow(l10n.summaryBigha, number(result.bigha)),
      ReportRow(l10n.summaryKatha, number(result.katha)),
      ReportRow(l10n.summaryShotok, NumberFormatter.shotok(result.shotok)),
    ]);
  }

  static ReportSection _measurement(Plot plot) {
    final l10n = appL10n;
    final method = plot.measurementMethod;
    final note = MeasurementEntryText.unitNote(method);
    final rows = <ReportRow>[
      ReportRow.heading(
        l10n.plotMeasureMethod(
          '${method.label}${note == null ? '' : ' ($note)'}',
        ),
      ),
    ];

    final parts = (plot.measurementSection?.parts ?? const [])
        .where((part) => part.hasInput)
        .toList();

    if (parts.isNotEmpty) {
      for (var i = 0; i < parts.length; i++) {
        final title = parts.length > 1
            ? l10n.plotPartTitle('${i + 1}'.localized, parts[i].shape.label)
            : parts[i].shape.label;
        rows.add(ReportRow.heading(title.localized));
        for (final section in PlotInputSection.fromPart(parts[i])) {
          final heading = section.heading;
          if (heading != null) rows.add(ReportRow.heading(heading.localized));
          for (final group in section.rows) {
            rows.addAll(_groupRows(group.$1, group.$2, method));
          }
        }
      }
    } else {
      final legacy = [
        (
          GroupTitle.display(GroupTitle.length),
          plot.lengthInputs ?? const <MeasurementInput>[],
        ),
        (
          GroupTitle.display(GroupTitle.width),
          plot.widthInputs ?? const <MeasurementInput>[],
        ),
      ];
      for (final group in legacy) {
        rows.addAll(_groupRows(group.$1, group.$2, method));
      }
    }

    if (rows.length == 1) {
      return ReportSection(l10n.plotSectionMeasurement, [
        ReportRow.heading(l10n.plotNoMeasurement),
      ]);
    }
    return ReportSection(l10n.plotSectionMeasurement, rows);
  }

  static List<ReportRow> _groupRows(
    String name,
    List<MeasurementInput> inputs,
    MeasurementMethod method,
  ) {
    final texts = <String>[];
    for (final input in inputs) {
      if (input.isEmpty) continue;
      final MeasurementValue value;
      try {
        value = input.toValue();
      } on FormatException {
        continue; // ভুল সংরক্ষিত মান বাদ দিয়ে বাকিটা দেখাই।
      }
      final entered = MeasurementEntryText.describe(value, method);
      final feet = MeasurementEntryText.asFeetAndInch(value, method);
      texts.add(method == MeasurementMethod.feet ? feet : '$entered → $feet');
    }
    if (texts.isEmpty) return const [];
    return [ReportRow(name.localized, texts.join('\n'))];
  }

  static ReportLetterhead _letterhead(AminProfile profile) {
    final l10n = appL10n;

    List<String> lines(List<(String, String)> fields) => [
      for (final field in fields)
        if (field.$2.trim().isNotEmpty) '${field.$1}: ${field.$2.trim()}',
    ];

    return ReportLetterhead(
      name: profile.name.trim(),
      leftLines: lines([
        (l10n.aminFatherName, profile.fatherName),
        (l10n.aminOffice, profile.officeName),
        (l10n.aminAddress, profile.address),
      ]),
      rightLines: lines([
        (l10n.aminLicenseNumber, profile.licenseNumber),
        (l10n.aminLicenseAuthority, profile.licenseAuthority),
        (l10n.aminMobile, profile.mobile.trim().localized),
      ]),
    );
  }
}
