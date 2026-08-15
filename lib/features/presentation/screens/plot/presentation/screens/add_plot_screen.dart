import 'package:flutter/material.dart';

import '../../../../../../app/app_colors.dart';
import '../../../../../../shared/widgets/app_bar_widget.dart';
import '../../../calculator/models/calculation_result.dart';
import '../../../calculator/models/measurement_input.dart';
import '../../../calculator/models/measurement_method.dart';
import '../../../calculator/screens/calculator_screen.dart';

enum AddPlotMode { createNew, fromCalculation }

class AddPlotScreen extends StatefulWidget {
  const AddPlotScreen({
    super.key,
    this.mode = AddPlotMode.createNew,
    this.calculationResult,
    this.measurementMethod,
    this.lengthInputs,
    this.widthInputs,
  });

  final AddPlotMode mode;

  final CalculationResult? calculationResult;
  final MeasurementMethod? measurementMethod;
  final List<MeasurementInput>? lengthInputs;
  final List<MeasurementInput>? widthInputs;

  @override
  State<AddPlotScreen> createState() => _AddPlotScreenState();
}

class _AddPlotScreenState extends State<AddPlotScreen> {
  final _formKey = GlobalKey<FormState>();

  // =========================================================
  // Administrative Location
  // =========================================================

  String? selectedDivision;
  String? selectedDistrict;
  String? selectedUnion;

  final TextEditingController mouzaController = TextEditingController();

  final TextEditingController jlNumberController = TextEditingController();

  // =========================================================
  // Plot Information
  // =========================================================

  final TextEditingController dagNumberController = TextEditingController();

  final TextEditingController khatianNumberController = TextEditingController();

  final TextEditingController ownerNameController = TextEditingController();

  // =========================================================
  // Bangladesh Administrative Data
  // =========================================================

  final List<String> divisions = const [
    'ঢাকা',
    'চট্টগ্রাম',
    'রাজশাহী',
    'খুলনা',
    'বরিশাল',
    'সিলেট',
    'রংপুর',
    'ময়মনসিংহ',
  ];

  final List<String> districts = const [
    'ঢাকা',
    'গাজীপুর',
    'নারায়ণগঞ্জ',
    'নরসিংদী',
    'মানিকগঞ্জ',
    'মুন্সিগঞ্জ',
    'টাঙ্গাইল',
    'কিশোরগঞ্জ',
  ];

  final List<String> unions = const ['ইউনিয়ন নির্বাচন করুন'];

  @override
  void dispose() {
    mouzaController.dispose();
    jlNumberController.dispose();
    dagNumberController.dispose();
    khatianNumberController.dispose();
    ownerNameController.dispose();

    super.dispose();
  }

  // =========================================================
  // Navigate to Calculator
  // =========================================================

  Future<void> _goToCalculator() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CalculatorScreen(
          plotContext: PlotCalculationContext(
            division: selectedDivision,
            district: selectedDistrict,
            union: selectedUnion,
            mouza: mouzaController.text.trim(),
            jlNumber: jlNumberController.text.trim(),
            dagNumber: dagNumberController.text.trim(),
            khatianNumber: khatianNumberController.text.trim(),
            ownerName: ownerNameController.text.trim(),
          ),
        ),
      ),
    );

    if (!mounted) {
      return;
    }

    if (result == true) {
      Navigator.pop(context, true);
    }
  }

  // =========================================================
  // Save Plot
  // =========================================================

  Future<void> _savePlot() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (widget.mode == AddPlotMode.createNew) {
      _showMessage('প্রথমে ক্যালকুলেটর দিয়ে জমির পরিমাপ সম্পন্ন করুন।');
      return;
    }

    /*
     * এখানে পরবর্তীতে PlotRepository-এর মাধ্যমে
     * Database-এ Plot save হবে।
     *
     * আপাতত UI flow সম্পন্ন করার জন্য success দেখানো হচ্ছে।
     */

    _showMessage('প্লট সফলভাবে সংরক্ষণ করা হয়েছে।');

    await Future.delayed(const Duration(milliseconds: 500));

    if (!mounted) {
      return;
    }

    Navigator.pop(context, true);
  }

  // =========================================================
  // Message
  // =========================================================

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  // =========================================================
  // Build
  // =========================================================

  @override
  Widget build(BuildContext context) {
    final fromCalculation = widget.mode == AddPlotMode.fromCalculation;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppBarWidget(
              leadingIcon: Icons.arrow_back_ios_new_outlined,
              onLeadingPressed: () {
                Navigator.pop(context);
              },
              title: fromCalculation ? 'প্লট সংরক্ষণ' : 'নতুন প্লট',
            ),

            Expanded(
              child: Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
                  children: [
                    // =====================================================
                    // Administrative Location
                    // =====================================================
                    const _SectionTitle(title: 'প্রশাসনিক অবস্থান'),

                    const SizedBox(height: 12),

                    _DropdownField(
                      label: 'বিভাগ',
                      hint: 'বিভাগ নির্বাচন করুন',
                      value: selectedDivision,
                      items: divisions,
                      onChanged: (value) {
                        setState(() {
                          selectedDivision = value;
                          selectedDistrict = null;
                          selectedUnion = null;
                        });
                      },
                      required: true,
                    ),

                    const SizedBox(height: 12),

                    _DropdownField(
                      label: 'জেলা',
                      hint: 'জেলা নির্বাচন করুন',
                      value: selectedDistrict,
                      items: selectedDivision == null ? const [] : districts,
                      onChanged: (value) {
                        setState(() {
                          selectedDistrict = value;
                          selectedUnion = null;
                        });
                      },
                      required: true,
                    ),

                    const SizedBox(height: 12),

                    _DropdownField(
                      label: 'ইউনিয়ন',
                      hint: 'ইউনিয়ন নির্বাচন করুন',
                      value: selectedUnion,
                      items: selectedDistrict == null ? const [] : unions,
                      onChanged: (value) {
                        setState(() {
                          selectedUnion = value;
                        });
                      },
                      required: true,
                    ),

                    const SizedBox(height: 12),

                    _TextField(
                      controller: mouzaController,
                      label: 'মৌজা / গ্রামের নাম',
                      hint: 'মৌজা / গ্রামের নাম লিখুন',
                      required: true,
                    ),

                    const SizedBox(height: 12),

                    _TextField(
                      controller: jlNumberController,
                      label: 'জে এল নাম্বার',
                      hint: 'জে এল নাম্বার লিখুন',
                      keyboardType: TextInputType.number,
                      required: true,
                    ),

                    const SizedBox(height: 28),

                    // =====================================================
                    // Plot Information
                    // =====================================================
                    const _SectionTitle(title: 'প্লট পরিচিতি'),

                    const SizedBox(height: 12),

                    _TextField(
                      controller: dagNumberController,
                      label: 'দাগ নাম্বার',
                      hint: 'দাগ নাম্বার লিখুন',
                      keyboardType: TextInputType.number,
                      required: true,
                    ),

                    const SizedBox(height: 12),

                    _TextField(
                      controller: khatianNumberController,
                      label: 'খতিয়ান নাম্বার',
                      hint: 'খতিয়ান নাম্বার লিখুন (ঐচ্ছিক)',
                      keyboardType: TextInputType.number,
                    ),

                    const SizedBox(height: 12),

                    _TextField(
                      controller: ownerNameController,
                      label: 'মালিকের নাম',
                      hint: 'মালিকের নাম লিখুন (ঐচ্ছিক)',
                    ),

                    const SizedBox(height: 28),

                    // =====================================================
                    // Calculation Result
                    // =====================================================
                    if (fromCalculation && widget.calculationResult != null)
                      _CalculationSummary(
                        result: widget.calculationResult!,
                        method: widget.measurementMethod,
                      ),

                    if (fromCalculation) const SizedBox(height: 20),

                    // =====================================================
                    // Action
                    // =====================================================
                    SizedBox(
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: fromCalculation
                            ? _savePlot
                            : _goToCalculator,
                        icon: Icon(
                          fromCalculation
                              ? Icons.save_outlined
                              : Icons.calculate_outlined,
                        ),
                        label: Text(
                          fromCalculation
                              ? 'সংরক্ষণ করুন'
                              : 'ক্যালকুলেটর দিয়ে যুক্ত করুন',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryColor,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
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

// ===================================================================
// Plot Calculation Context
// ===================================================================

class PlotCalculationContext {
  const PlotCalculationContext({
    required this.division,
    required this.district,
    required this.union,
    required this.mouza,
    required this.jlNumber,
    required this.dagNumber,
    required this.khatianNumber,
    required this.ownerName,
  });

  final String? division;
  final String? district;
  final String? union;

  final String mouza;
  final String jlNumber;

  final String dagNumber;
  final String khatianNumber;
  final String ownerName;
}

// ===================================================================
// Section Title
// ===================================================================

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
    );
  }
}

// ===================================================================
// Text Field
// ===================================================================

class _TextField extends StatelessWidget {
  const _TextField({
    required this.controller,
    required this.label,
    required this.hint,
    this.keyboardType,
    this.required = false,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final TextInputType? keyboardType;
  final bool required;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: required
          ? (value) {
              if (value == null || value.trim().isEmpty) {
                return '$label অবশ্যই দিতে হবে';
              }

              return null;
            }
          : null,
    );
  }
}

// ===================================================================
// Dropdown
// ===================================================================

class _DropdownField extends StatelessWidget {
  const _DropdownField({
    required this.label,
    required this.hint,
    required this.value,
    required this.items,
    required this.onChanged,
    this.required = false,
  });

  final String label;
  final String hint;
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final bool required;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      hint: Text(hint),
      items: items
          .map(
            (item) => DropdownMenuItem<String>(value: item, child: Text(item)),
          )
          .toList(),
      onChanged: items.isEmpty ? null : onChanged,
      validator: required
          ? (value) {
              if (value == null || value.isEmpty) {
                return '$label নির্বাচন করুন';
              }

              return null;
            }
          : null,
    );
  }
}

// ===================================================================
// Calculation Summary
// ===================================================================

class _CalculationSummary extends StatelessWidget {
  const _CalculationSummary({required this.result, required this.method});

  final CalculationResult result;
  final MeasurementMethod? method;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primaryColor.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'হিসাবের ফলাফল',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          if (method != null)
            _SummaryRow(title: 'পরিমাপের মাধ্যম', value: method!.label),

          _SummaryRow(title: 'বর্গফুট', value: _format(result.squareFeet)),

          _SummaryRow(title: 'বিঘা', value: _format(result.bigha)),

          _SummaryRow(title: 'কাঠা', value: _format(result.katha)),

          _SummaryRow(title: 'শতক', value: _format(result.shotok)),
        ],
      ),
    );
  }

  String _format(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }

    return value.toStringAsFixed(3);
  }
}

// ===================================================================
// Summary Row
// ===================================================================

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(title, style: const TextStyle(color: Colors.blueGrey)),
          ),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
