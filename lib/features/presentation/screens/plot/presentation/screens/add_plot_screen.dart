import 'package:flutter/material.dart';

import '../../../../../../app/app_colors.dart';
import '../../../../../../shared/widgets/app_bar_widget.dart';

import '../../../calculator/models/calculation_result.dart';
import '../../../calculator/models/measurement_input.dart';
import '../../../calculator/models/measurement_method.dart';
import '../../../calculator/screens/calculator_screen.dart';

import '../models/plot_calculation_context.dart';
import '../widgets/add_plot_calculation_summary.dart';
import '../widgets/add_plot_dropdown_field.dart';
import '../widgets/add_plot_section_title.dart';
import '../widgets/add_plot_text_field.dart';

enum AddPlotMode {
  createNew,
  fromCalculation,
}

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

  String? selectedDivision;
  String? selectedDistrict;
  String? selectedUnion;

  final mouzaController = TextEditingController();
  final jlNumberController = TextEditingController();

  final dagNumberController = TextEditingController();
  final khatianNumberController = TextEditingController();
  final ownerNameController = TextEditingController();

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

  final List<String> unions = const [
    'ইউনিয়ন নির্বাচন করুন',
  ];

  bool get fromCalculation =>
      widget.mode == AddPlotMode.fromCalculation;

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
  // Calculator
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
  // Save
  // =========================================================

  Future<void> _savePlot() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (!fromCalculation) {
      _showMessage(
        'প্রথমে ক্যালকুলেটর দিয়ে জমির পরিমাপ সম্পন্ন করুন।',
      );
      return;
    }

    _showMessage(
      'প্লট সফলভাবে সংরক্ষণ করা হয়েছে।',
    );

    await Future.delayed(
      const Duration(milliseconds: 500),
    );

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
      ..showSnackBar(
        SnackBar(
          content: Text(message),
        ),
      );
  }

  // =========================================================
  // Build
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppBarWidget(
              leadingIcon: Icons.arrow_back_ios_new_outlined,
              onLeadingPressed: () {
                Navigator.pop(context);
              },
              title: fromCalculation
                  ? 'প্লট সংরক্ষণ'
                  : 'নতুন প্লট',
            ),

            Expanded(
              child: Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(
                    16,
                    16,
                    16,
                    32,
                  ),
                  children: [
                    _buildAdministrativeSection(),

                    const SizedBox(height: 28),

                    _buildPlotInformationSection(),

                    if (fromCalculation &&
                        widget.calculationResult != null) ...[
                      const SizedBox(height: 28),
                      AddPlotCalculationSummary(
                        result: widget.calculationResult!,
                        method: widget.measurementMethod,
                      ),
                    ],

                    const SizedBox(height: 20),

                    _buildActionButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // Administrative
  // =========================================================

  Widget _buildAdministrativeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AddPlotSectionTitle(
          title: 'প্রশাসনিক অবস্থান',
        ),

        const SizedBox(height: 12),

        AddPlotDropdownField(
          label: 'বিভাগ',
          hint: 'বিভাগ নির্বাচন করুন',
          value: selectedDivision,
          items: divisions,
          required: true,
          onChanged: (value) {
            setState(() {
              selectedDivision = value;
              selectedDistrict = null;
              selectedUnion = null;
            });
          },
        ),

        const SizedBox(height: 12),

        AddPlotDropdownField(
          label: 'জেলা',
          hint: 'জেলা নির্বাচন করুন',
          value: selectedDistrict,
          items: selectedDivision == null
              ? const []
              : districts,
          required: true,
          onChanged: (value) {
            setState(() {
              selectedDistrict = value;
              selectedUnion = null;
            });
          },
        ),

        const SizedBox(height: 12),

        AddPlotDropdownField(
          label: 'ইউনিয়ন',
          hint: 'ইউনিয়ন নির্বাচন করুন',
          value: selectedUnion,
          items: selectedDistrict == null
              ? const []
              : unions,
          required: true,
          onChanged: (value) {
            setState(() {
              selectedUnion = value;
            });
          },
        ),

        const SizedBox(height: 12),

        AddPlotTextField(
          controller: mouzaController,
          label: 'মৌজা / গ্রামের নাম',
          hint: 'মৌজা / গ্রামের নাম লিখুন',
          required: true,
        ),

        const SizedBox(height: 12),

        AddPlotTextField(
          controller: jlNumberController,
          label: 'জে এল নাম্বার',
          hint: 'জে এল নাম্বার লিখুন',
          keyboardType: TextInputType.number,
          required: true,
        ),
      ],
    );
  }

  // =========================================================
  // Plot Information
  // =========================================================

  Widget _buildPlotInformationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AddPlotSectionTitle(
          title: 'প্লট পরিচিতি',
        ),

        const SizedBox(height: 12),

        AddPlotTextField(
          controller: dagNumberController,
          label: 'দাগ নাম্বার',
          hint: 'দাগ নাম্বার লিখুন',
          keyboardType: TextInputType.number,
          required: true,
        ),

        const SizedBox(height: 12),

        AddPlotTextField(
          controller: khatianNumberController,
          label: 'খতিয়ান নাম্বার',
          hint: 'খতিয়ান নাম্বার লিখুন (ঐচ্ছিক)',
          keyboardType: TextInputType.number,
        ),

        const SizedBox(height: 12),

        AddPlotTextField(
          controller: ownerNameController,
          label: 'মালিকের নাম',
          hint: 'মালিকের নাম লিখুন (ঐচ্ছিক)',
        ),
      ],
    );
  }

  // =========================================================
  // Action
  // =========================================================

  Widget _buildActionButton() {
    return SizedBox(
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
    );
  }
}