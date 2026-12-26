import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/core/utils/number_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../settings/widgets/unit_definition_banner.dart';
import '../providers/converter_providers.dart';
import 'converter_input_card.dart';
import 'converter_result_list.dart';

/// "একক রূপান্তর" অংশ: একক ও পরিমাণ লিখলে সব এককে ফল দেখায়।
class ConverterTab extends ConsumerStatefulWidget {
  const ConverterTab({super.key});

  @override
  ConsumerState<ConverterTab> createState() => _ConverterTabState();
}

class _ConverterTabState extends ConsumerState<ConverterTab> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// একক বদলালে ঘরের সংখ্যাও নতুন মানে বদলায়। টাইপ করার সময় কিছু করে না।
  void _syncField(String input) {
    final same =
        NumberParser.normalize(_controller.text) ==
        NumberParser.normalize(input);
    if (same) return;

    final text = currentDigitStyle.apply(input);
    _controller.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(converterProvider.select((s) => s.input), (_, next) {
      _syncField(next);
    });

    final state = ref.watch(converterProvider);
    final notifier = ref.read(converterProvider.notifier);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      child: Column(
        children: [
          const UnitDefinitionBanner(),
          const SizedBox(height: 12),
          ConverterInputCard(
            selectedUnit: state.unit,
            controller: _controller,
            onUnitChanged: notifier.selectUnit,
            onChanged: notifier.updateInput,
          ),
          if (state.error != null) ...[
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                state.error!,
                style: const TextStyle(
                  color: AppColors.errorTextColor,
                  fontSize: 13,
                ),
              ),
            ),
          ],
          const SizedBox(height: 18),
          ConverterResultList(results: state.results, selectedUnit: state.unit),
        ],
      ),
    );
  }
}
