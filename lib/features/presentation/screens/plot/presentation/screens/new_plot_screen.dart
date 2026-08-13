import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../app/app_colors.dart';
import '../../../../../../shared/utils/app_snackbar.dart';
import '../../../../../../shared/widgets/app_bar_widget.dart';
import '../../../calculator/models/measurement_method.dart';
import '../../../calculator/screens/calculator_screen.dart';
import '../../domain/entities/plot.dart';
import '../../models/plot_draft.dart';
import '../providers/plot_provider.dart';

class NewPlotScreen extends StatefulWidget {
  const NewPlotScreen({super.key, this.initialDraft});

  final PlotDraft? initialDraft;

  @override
  State<NewPlotScreen> createState() => _NewPlotScreenState();
}

class _NewPlotScreenState extends State<NewPlotScreen> {
  late String? division;
  late String? district;
  late String? union;
  late String? mouza;

  late final TextEditingController jlController;
  late final TextEditingController dagController;
  late final TextEditingController khatianController;
  late final TextEditingController ownerController;

  PlotDraft? draft;

  @override
  void initState() {
    super.initState();

    final initial = widget.initialDraft;

    draft = initial;

    division = initial?.division;
    district = initial?.district;
    union = initial?.union;
    mouza = initial?.mouza;

    jlController = TextEditingController(text: initial?.jlNumber ?? '');

    dagController = TextEditingController(text: initial?.dagNumber ?? '');

    khatianController = TextEditingController(
      text: initial?.khatianNumber ?? '',
    );

    ownerController = TextEditingController(text: initial?.ownerName ?? '');
  }

  @override
  void dispose() {
    jlController.dispose();
    dagController.dispose();
    khatianController.dispose();
    ownerController.dispose();

    super.dispose();
  }

  // =========================================
  // Open Calculator
  // =========================================

  Future<void> _openCalculator() async {
    final result = await Navigator.push<PlotDraft>(
      context,
      MaterialPageRoute(
        builder: (_) => CalculatorScreen(initialPlotDraft: _buildDraft()),
      ),
    );

    if (!mounted || result == null) {
      return;
    }

    setState(() {
      draft = result;
    });
  }

  // =========================================
  // Build Draft
  // =========================================

  PlotDraft _buildDraft() {
    return PlotDraft(
      division: division,
      district: district,
      union: union,
      mouza: mouza,
      jlNumber: jlController.text.trim(),
      dagNumber: dagController.text.trim(),
      khatianNumber: khatianController.text.trim(),
      ownerName: ownerController.text.trim(),
      measurementMethod: draft?.measurementMethod,
      lengthInputs: draft?.lengthInputs ?? const [],
      widthInputs: draft?.widthInputs ?? const [],
      calculationResult: draft?.calculationResult,
      historyId: draft?.historyId,
    );
  }

  // =========================================
  // Save Plot
  // =========================================

  Future<void> _savePlot() async {
    if (dagController.text.trim().isEmpty) {
      AppSnackBar.show(context, 'দাগ নম্বর অবশ্যই দিতে হবে।');
      return;
    }

    if (draft?.calculationResult == null) {
      AppSnackBar.show(context, 'প্রথমে ক্যালকুলেটর দিয়ে জমির পরিমাপ করুন।');
      return;
    }

    final plotDraft = _buildDraft();

    final plot = Plot(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      division: plotDraft.division ?? '',
      district: plotDraft.district ?? '',
      upazila: '',
      union: plotDraft.union ?? '',
      mouza: plotDraft.mouza ?? '',
      jlNumber: plotDraft.jlNumber ?? '',
      dagNumber: plotDraft.dagNumber ?? '',
      khatianNumber: plotDraft.khatianNumber,
      ownerName: plotDraft.ownerName,
      shotok: plotDraft.calculationResult!.shotok,
      measurementMethod: plotDraft.measurementMethod!,
      createdAt: DateTime.now(),
      lengthInputs: plotDraft.lengthInputs,
      widthInputs: plotDraft.widthInputs,
      calculationResult: plotDraft.calculationResult,
    );

    await context.read<PlotProvider>().addPlot(plot);

    if (!mounted) return;

    AppSnackBar.show(context, 'প্লট সফলভাবে সংরক্ষণ করা হয়েছে।');

    Navigator.pop(context, plot);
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
            AppBarWidget(
              leading: Icons.close,
              onPressed: () {
                Navigator.pop(context);
              },
              title: 'নতুন প্লট যোগ করুন',
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'প্রশাসনিক অবস্থান',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 8),

                    _DropdownField(
                      value: division,
                      hint: 'বিভাগ',
                      items: const [
                        'ঢাকা',
                        'চট্টগ্রাম',
                        'রাজশাহী',
                        'খুলনা',
                        'বরিশাল',
                        'সিলেট',
                        'রংপুর',
                        'ময়মনসিংহ',
                      ],
                      onChanged: (value) {
                        setState(() {
                          division = value;
                          district = null;
                          union = null;
                          mouza = null;
                        });
                      },
                    ),

                    const SizedBox(height: 10),

                    _DropdownField(
                      value: district,
                      hint: 'জেলা',
                      items: const ['ঢাকা', 'গাজীপুর', 'নারায়ণগঞ্জ', 'নরসিংদী'],
                      onChanged: (value) {
                        setState(() {
                          district = value;
                          union = null;
                          mouza = null;
                        });
                      },
                    ),

                    const SizedBox(height: 10),

                    _DropdownField(
                      value: union,
                      hint: 'ইউনিয়ন',
                      items: const ['নমুনা ইউনিয়ন'],
                      onChanged: (value) {
                        setState(() {
                          union = value;
                          mouza = null;
                        });
                      },
                    ),

                    const SizedBox(height: 10),

                    _DropdownField(
                      value: mouza,
                      hint: 'মৌজা / গ্রাম',
                      items: const ['নমুনা মৌজা'],
                      onChanged: (value) {
                        setState(() {
                          mouza = value;
                        });
                      },
                    ),

                    const SizedBox(height: 10),

                    _TextField(controller: jlController, hint: 'জে এল নং'),

                    const SizedBox(height: 24),

                    const Text(
                      'প্লট পরিচিতি',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        Expanded(
                          child: _TextField(
                            controller: dagController,
                            hint: 'দাগ নং *',
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _TextField(
                            controller: khatianController,
                            hint: 'খতিয়ান',
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    _TextField(
                      controller: ownerController,
                      hint: 'মালিকের নাম',
                    ),

                    const SizedBox(height: 24),

                    // =================================
                    // Calculation
                    // =================================
                    const Text(
                      'জমির পরিমাপ',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 8),

                    if (draft?.calculationResult == null)
                      InkWell(
                        onTap: _openCalculator,
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          height: 100,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.calculate_outlined,
                                size: 32,
                                color: AppColors.primaryColor,
                              ),
                              SizedBox(height: 8),
                              Text('ক্যালকুলেটর দিয়ে যুক্ত করুন'),
                            ],
                          ),
                        ),
                      )
                    else
                      _CalculationSummary(
                        draft: draft!,
                        onEdit: _openCalculator,
                      ),

                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton.icon(
                        onPressed: _savePlot,
                        icon: const Icon(Icons.save_outlined),
                        label: const Text(
                          'প্লট সংরক্ষণ করুন',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================
// Dropdown
// =============================================

class _DropdownField extends StatelessWidget {
  const _DropdownField({
    required this.value,
    required this.hint,
    required this.items,
    required this.onChanged,
  });

  final String? value;
  final String hint;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      items: items
          .map(
            (item) => DropdownMenuItem<String>(value: item, child: Text(item)),
          )
          .toList(),
      onChanged: onChanged,
    );
  }
}

// =============================================
// Text Field
// =============================================

class _TextField extends StatelessWidget {
  const _TextField({required this.controller, required this.hint});

  final TextEditingController controller;
  final String hint;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

// =============================================
// Calculation Summary
// =============================================

class _CalculationSummary extends StatelessWidget {
  const _CalculationSummary({required this.draft, required this.onEdit});

  final PlotDraft draft;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final result = draft.calculationResult!;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'পরিমাপের ফলাফল',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              TextButton(onPressed: onEdit, child: const Text('পরিবর্তন')),
            ],
          ),

          const SizedBox(height: 8),

          Text(
            'পদ্ধতি: '
            '${draft.measurementMethod?.label ?? '-'}',
          ),

          const SizedBox(height: 6),

          Text(
            '${result.shotok.toStringAsFixed(3)} শতক',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
