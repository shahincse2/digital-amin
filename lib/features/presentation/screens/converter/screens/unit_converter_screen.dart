import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../shared/widgets/app_bar_widget.dart';
import '../../land_price/screens/land_price_tab.dart';
import '../providers/converter_mode_provider.dart';
import '../widgets/converter_mode_switch.dart';
import '../widgets/converter_tab.dart';

/// "রূপান্তর" ট্যাব: উপরে দুই বাটনে বাছা যায় একক রূপান্তর বা জমির মূল্য।
/// দুই অংশই খোলা থাকে (IndexedStack), তাই বদলে ফিরলে লেখা যেমন ছিল তেমন থাকে।
class UnitConverterScreen extends ConsumerWidget {
  const UnitConverterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(converterModeProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppBarWidget(title: context.l10n.converterTitle, centerTitle: true),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: ConverterModeSwitch(
                mode: mode,
                onChanged: ref.read(converterModeProvider.notifier).select,
              ),
            ),
            Expanded(
              child: IndexedStack(
                index: mode.index,
                children: const [ConverterTab(), LandPriceTab()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
