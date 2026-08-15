import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../shared/widgets/app_bar_widget.dart';
import '../models/land_unit.dart';
import '../providers/unit_converter_provider.dart';
import '../widgets/converter_input_card.dart';
import '../widgets/converter_result_list.dart';

class UnitConverterScreen extends StatefulWidget {
  const UnitConverterScreen({super.key});

  @override
  State<UnitConverterScreen> createState() => _UnitConverterScreenState();
}

class _UnitConverterScreenState extends State<UnitConverterScreen> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();

    _controller = TextEditingController();
  }

  // =========================================
  // Unit Changed
  // =========================================

  void _onUnitChanged(BuildContext context, LandUnit unit) {
    final provider = context.read<UnitConverterProvider>();

    final convertedValue = provider.selectUnit(unit);

    if (convertedValue != null) {
      _controller.text = _formatInput(convertedValue);

      _controller.selection = TextSelection.collapsed(
        offset: _controller.text.length,
      );
    }
  }

  // =========================================
  // Input Changed
  // =========================================

  void _onInputChanged(BuildContext context, String value) {
    context.read<UnitConverterProvider>().updateInput(value);
  }

  // =========================================
  // Format Input
  // =========================================

  String _formatInput(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }

    return value.toStringAsFixed(4).replaceFirst(RegExp(r'\.?0+$'), '');
  }

  // =========================================
  // Build
  // =========================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppBarWidget(
              title: 'ভূমি একক রূপান্তরকারী',
              centerTitle: true,
            ),

            Expanded(
              child: Consumer<UnitConverterProvider>(
                builder: (context, provider, child) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                    child: Column(
                      children: [
                        // =========================
                        // Input Card
                        // =========================
                        ConverterInputCard(
                          selectedUnit: provider.selectedUnit,
                          controller: _controller,
                          onUnitChanged: (unit) {
                            _onUnitChanged(context, unit);
                          },
                          onChanged: (value) {
                            _onInputChanged(context, value);
                          },
                        ),

                        // =========================
                        // Error
                        // =========================
                        if (provider.errorMessage != null) ...[
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              provider.errorMessage!,
                              style: const TextStyle(
                                color: Colors.red,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],

                        const SizedBox(height: 18),

                        // =========================
                        // Results
                        // =========================
                        ConverterResultList(
                          results: provider.results,
                          selectedUnit: provider.selectedUnit,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================
  // Dispose
  // =========================================

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }
}
