import 'package:digital_amin/app/app_scaffold.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/shared/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';

import '../widgets/guide_convert_section.dart';
import '../widgets/guide_length_section.dart';
import '../widgets/guide_price_section.dart';
import '../widgets/guide_shape_section.dart';

/// "হিসাব কীভাবে হয়": নিজের সংখ্যা লিখলে অ্যাপের হিসাব খাতার মতো ধাপে ধাপে দেখায়।
class CalcGuideScreen extends StatefulWidget {
  const CalcGuideScreen({super.key});

  @override
  State<CalcGuideScreen> createState() => _CalcGuideScreenState();
}

class _CalcGuideScreenState extends State<CalcGuideScreen> {
  int _section = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final titles = [
      l10n.converterModeConvert,
      l10n.guideSectionLength,
      l10n.guideSectionShape,
      l10n.landPriceTab,
    ];

    const sections = [
      GuideConvertSection(),
      GuideLengthSection(),
      GuideShapeSection(),
      GuidePriceSection(),
    ];

    return AppScaffold(
      body: Column(
        children: [
          AppBarWidget(
            leadingIcon: Icons.arrow_back_ios_new_outlined,
            onLeadingPressed: Navigator.of(context).pop,
            title: l10n.guideTitle,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.guideIntro, style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (var i = 0; i < titles.length; i++)
                          Padding(
                            padding: const EdgeInsetsDirectional.only(end: 8),
                            child: ChoiceChip(
                              label: Text(
                                titles[i],
                                style: const TextStyle(fontSize: 16),
                              ),
                              selected: i == _section,
                              onSelected: (_) => setState(() => _section = i),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  // সব অংশ খোলা থাকে (লেখা হারায় না), কিন্তু জায়গা নেয় শুধু বাছাইটা।
                  for (var i = 0; i < sections.length; i++)
                    Visibility(
                      visible: i == _section,
                      maintainState: true,
                      child: sections[i],
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
