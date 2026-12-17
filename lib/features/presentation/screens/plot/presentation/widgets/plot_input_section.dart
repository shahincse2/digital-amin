import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/core/utils/digit_style.dart';

import '../../../calculator/models/group_title.dart';
import '../../../calculator/models/land_shape.dart';
import '../../../calculator/models/land_shape_measurement.dart';
import '../../../calculator/models/measurement_input.dart';

/// একটি অংশের মাপের একটি ভাগ।
///
/// সাধারণ আকৃতিতে পুরো অংশ একটি ভাগ ([heading] নেই)। অনিয়মিত জমিতে
/// একাধিক ত্রিভুজ থাকলে প্রতি ত্রিভুজ আলাদা ভাগ ("ত্রিভুজ ১")।
class PlotInputSection {
  const PlotInputSection({this.heading, required this.rows});

  /// ভাগের শিরোনাম (ASCII অঙ্কে; দেখানোর সময় `.localized` হয়)।
  final String? heading;

  /// (নাম, ইনপুট তালিকা) জোড়া, যেমন ("বাহু 1", [...])।
  final List<(String, List<MeasurementInput>)> rows;

  /// [part]-কে ভাগে ভাঙে।
  static List<PlotInputSection> fromPart(LandShapeMeasurement part) {
    final groups = part.groups;
    final isTriangleSplit =
        part.shape == LandShape.polygon &&
        groups.length > 3 &&
        groups.length % 3 == 0;

    if (!isTriangleSplit) {
      return [
        PlotInputSection(
          rows: [
            for (final group in groups) (group.displayTitle, group.inputs),
          ],
        ),
      ];
    }

    return [
      for (var start = 0; start < groups.length; start += 3)
        PlotInputSection(
          heading: appL10n.triangleHeading('${start ~/ 3 + 1}'.localized),
          rows: [
            for (var side = 0; side < 3; side++)
              (
                GroupTitle.display('side${side + 1}'),
                groups[start + side].inputs,
              ),
          ],
        ),
    ];
  }
}
