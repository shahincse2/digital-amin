import 'package:digital_amin/core/l10n/app_l10n.dart';
import 'package:digital_amin/features/presentation/screens/calculator/models/land_shape.dart';
import 'package:digital_amin/features/presentation/screens/plot/presentation/widgets/plot_input_section.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/measurement_builders.dart';

void main() {
  test('বহুভুজের দুই ত্রিভুজ আলাদা ভাগে ভাঙে', () {
    final part = shape(LandShape.polygon, ['3', '4', '5', '6', '8', '10']);

    final sections = PlotInputSection.fromPart(part);

    expect(sections, hasLength(2));
    expect(sections[0].heading, appL10n.triangleHeading('১'));
    expect(sections[1].heading, appL10n.triangleHeading('২'));
    expect(sections[1].rows.map((row) => row.$1), [
      appL10n.fieldSide1,
      appL10n.fieldSide2,
      appL10n.fieldSide3,
    ]);
    expect(sections[1].rows.first.$2.single.primaryValue, '6');
  });

  test('একটি ত্রিভুজ হলে ভাগ হয় না', () {
    final part = shape(LandShape.polygon, ['3', '4', '5']);

    final sections = PlotInputSection.fromPart(part);

    expect(sections, hasLength(1));
    expect(sections.single.heading, isNull);
  });

  test('অন্য আকৃতি একটি ভাগেই থাকে', () {
    final part = shape(LandShape.rectangle, ['68', '32']);

    final sections = PlotInputSection.fromPart(part);

    expect(sections, hasLength(1));
    expect(sections.single.rows, hasLength(2));
  });
}
