import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../app/app_colors.dart';
import '../../../../../../shared/utils/app_snack_bar.dart';
import '../../../../../../shared/widgets/app_bar_widget.dart';

import '../../../calculator/models/measurement_method.dart';
import '../../../calculator/screens/calculator_screen.dart';

import '../../data/bangladesh_location_data.dart';
import '../../domain/entities/plot.dart';
import '../../models/plot_draft.dart';
import '../providers/plot_provider.dart';

class NewPlotScreen extends StatefulWidget {
  const NewPlotScreen({super.key, this.initialDraft, this.editingPlot});

  final PlotDraft? initialDraft;

  /// নতুন প্লট হলে null থাকবে।
  /// Edit করার সময় যে Plot edit করা হচ্ছে সেটি এখানে থাকবে।
  final Plot? editingPlot;

  bool get isEditing => editingPlot != null;

  @override
  State<NewPlotScreen> createState() => _NewPlotScreenState();
}

class _NewPlotScreenState extends State<NewPlotScreen> {
  // =========================================
  // Administrative Values
  // =========================================

  String? division;
  String? district;
  String? upazila;
  String? union;
  String? mouza;

  // =========================================
  // Administrative IDs
  // =========================================

  String? divisionId;
  String? districtId;
  String? upazilaId;
  String? unionId;

  // =========================================
  // Loading
  // =========================================

  bool _isLocationLoading = true;
  String? _locationError;

  // =========================================
  // Controllers
  // =========================================

  late final TextEditingController jlController;
  late final TextEditingController dagController;
  late final TextEditingController khatianController;
  late final TextEditingController ownerController;

  // =========================================
  // Draft
  // =========================================

  PlotDraft? draft;

  // =========================================
  // Init
  // =========================================

  @override
  void initState() {
    super.initState();

    final editingPlot = widget.editingPlot;
    final initial = widget.initialDraft;

    if (editingPlot != null) {
      // =======================================
      // Edit Existing Plot
      // =======================================

      division = editingPlot.division;
      district = editingPlot.district;
      upazila = editingPlot.upazila;
      union = editingPlot.union;
      mouza = editingPlot.mouza;

      jlController = TextEditingController(text: editingPlot.jlNumber);

      dagController = TextEditingController(text: editingPlot.dagNumber);

      khatianController = TextEditingController(
        text: editingPlot.khatianNumber ?? '',
      );

      ownerController = TextEditingController(
        text: editingPlot.ownerName ?? '',
      );

      draft = PlotDraft(
        division: editingPlot.division,
        district: editingPlot.district,
        upazila: editingPlot.upazila,
        union: editingPlot.union,
        mouza: editingPlot.mouza,
        jlNumber: editingPlot.jlNumber,
        dagNumber: editingPlot.dagNumber,
        khatianNumber: editingPlot.khatianNumber,
        ownerName: editingPlot.ownerName,
        measurementMethod: editingPlot.measurementMethod,
        lengthInputs: editingPlot.lengthInputs ?? const [],
        widthInputs: editingPlot.widthInputs ?? const [],
        calculationResult: editingPlot.calculationResult,
      );
    } else {
      // =======================================
      // New Plot
      // =======================================

      draft = initial;

      division = initial?.division;
      district = initial?.district;
      upazila = initial?.upazila;
      union = initial?.union;
      mouza = initial?.mouza;

      jlController = TextEditingController(text: initial?.jlNumber ?? '');

      dagController = TextEditingController(text: initial?.dagNumber ?? '');

      khatianController = TextEditingController(
        text: initial?.khatianNumber ?? '',
      );

      ownerController = TextEditingController(text: initial?.ownerName ?? '');
    }

    _loadLocationData();
  }

  // =========================================
  // Load Location Data
  // =========================================

  Future<void> _loadLocationData() async {
    try {
      await BangladeshLocationData.load();

      if (!mounted) {
        return;
      }

      setState(() {
        _isLocationLoading = false;
        _locationError = null;
      });

      _restoreInitialLocation();
    } catch (e) {
      if (!mounted) {
        return;
      }

      setState(() {
        _isLocationLoading = false;
        _locationError = 'প্রশাসনিক তথ্য লোড করা যায়নি।';
      });
    }
  }

  // =========================================
  // Restore Initial Location
  // =========================================

  void _restoreInitialLocation() {
    if (division == null) {
      return;
    }

    final divisionItem = BangladeshLocationData.divisions
        .cast<Map<String, dynamic>?>()
        .firstWhere((item) => item?['bn_name'] == division, orElse: () => null);

    if (divisionItem == null) {
      return;
    }

    divisionId = divisionItem['id'].toString();

    // =======================================
    // District
    // =======================================

    final districts = BangladeshLocationData.districts(divisionId!);

    final districtItem = districts.cast<Map<String, dynamic>?>().firstWhere(
      (item) => item?['bn_name'] == district,
      orElse: () => null,
    );

    if (districtItem == null) {
      setState(() {});
      return;
    }

    districtId = districtItem['id'].toString();

    // =======================================
    // Upazila
    // =======================================

    final upazilas = BangladeshLocationData.upazilas(districtId!);

    final upazilaItem = upazilas.cast<Map<String, dynamic>?>().firstWhere(
      (item) => item?['bn_name'] == upazila,
      orElse: () => null,
    );

    if (upazilaItem == null) {
      setState(() {});
      return;
    }

    upazilaId = upazilaItem['id'].toString();

    // =======================================
    // Union
    // =======================================

    final unions = BangladeshLocationData.unions(upazilaId!);

    final unionItem = unions.cast<Map<String, dynamic>?>().firstWhere(
      (item) => item?['bn_name'] == union,
      orElse: () => null,
    );

    if (unionItem != null) {
      unionId = unionItem['id'].toString();
    }

    setState(() {});
  }

  // =========================================
  // Dispose
  // =========================================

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
      upazila: upazila,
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
  // Save / Update Plot
  // =========================================

  Future<void> _savePlot() async {
    // =======================================
    // Required Administrative Fields
    // =======================================

    if (division == null || division!.trim().isEmpty) {
      AppSnackBar.show(context, 'বিভাগ নির্বাচন করুন।');
      return;
    }

    if (district == null || district!.trim().isEmpty) {
      AppSnackBar.show(context, 'জেলা নির্বাচন করুন।');
      return;
    }

    if (upazila == null || upazila!.trim().isEmpty) {
      AppSnackBar.show(context, 'উপজেলা নির্বাচন করুন।');
      return;
    }

    if (union == null || union!.trim().isEmpty) {
      AppSnackBar.show(context, 'ইউনিয়ন নির্বাচন করুন।');
      return;
    }

    if (mouza == null || mouza!.trim().isEmpty) {
      AppSnackBar.show(context, 'মৌজা / গ্রাম নির্বাচন করুন।');
      return;
    }

    // =======================================
    // Required Plot Fields
    // =======================================

    if (jlController.text.trim().isEmpty) {
      AppSnackBar.show(context, 'জে এল নাম্বার দিতে হবে।');
      return;
    }

    if (dagController.text.trim().isEmpty) {
      AppSnackBar.show(context, 'দাগ নম্বর অবশ্যই দিতে হবে।');
      return;
    }

    // =======================================
    // Calculation
    // =======================================

    if (draft?.calculationResult == null) {
      AppSnackBar.show(context, 'প্রথমে ক্যালকুলেটর দিয়ে জমির পরিমাপ করুন।');
      return;
    }

    if (draft?.measurementMethod == null) {
      AppSnackBar.show(context, 'পরিমাপের মাধ্যম পাওয়া যায়নি।');
      return;
    }

    final plotDraft = _buildDraft();

    // =======================================
    // Create Plot Object
    // =======================================

    final plot = Plot(
      // Edit হলে পুরোনো ID রাখতে হবে।
      // নতুন হলে নতুন ID তৈরি হবে।
      id:
          widget.editingPlot?.id ??
          DateTime.now().microsecondsSinceEpoch.toString(),

      division: plotDraft.division ?? '',
      district: plotDraft.district ?? '',
      upazila: plotDraft.upazila ?? '',
      union: plotDraft.union ?? '',
      mouza: plotDraft.mouza ?? '',

      jlNumber: plotDraft.jlNumber ?? '',
      dagNumber: plotDraft.dagNumber ?? '',

      // Optional
      khatianNumber: plotDraft.khatianNumber,
      ownerName: plotDraft.ownerName,

      shotok: plotDraft.calculationResult!.shotok,

      measurementMethod: plotDraft.measurementMethod!,

      // Edit হলে original createdAt থাকবে।
      // এতে edit করার পর plot নতুন record হিসেবে দেখাবে না।
      createdAt: widget.editingPlot?.createdAt ?? DateTime.now(),

      lengthInputs: plotDraft.lengthInputs,
      widthInputs: plotDraft.widthInputs,

      calculationResult: plotDraft.calculationResult,
    );

    // =======================================
    // Repository Operation
    // =======================================

    try {
      final provider = context.read<PlotProvider>();

      if (widget.isEditing) {
        await provider.updatePlot(plot);

        if (!mounted) {
          return;
        }

        AppSnackBar.show(context, 'প্লটের তথ্য সফলভাবে আপডেট করা হয়েছে।');
      } else {
        await provider.addPlot(plot);

        if (!mounted) {
          return;
        }

        AppSnackBar.show(context, 'প্লট সফলভাবে সংরক্ষণ করা হয়েছে।');
      }

      // Updated Plot ফেরত পাঠানো হচ্ছে।
      Navigator.pop(context, plot);
    } catch (e) {
      if (!mounted) {
        return;
      }

      AppSnackBar.show(
        context,
        widget.isEditing ? 'প্লট আপডেট করা যায়নি।' : 'প্লট সংরক্ষণ করা যায়নি।',
      );
    }
  }

  // =========================================
  // Select Division
  // =========================================

  void _onDivisionChanged(String? value) {
    if (value == null) {
      return;
    }

    final selected = BangladeshLocationData.divisions.firstWhere(
      (item) => item['id'].toString() == value,
    );

    setState(() {
      divisionId = selected['id'].toString();
      division = selected['bn_name'].toString();

      districtId = null;
      district = null;

      upazilaId = null;
      upazila = null;

      unionId = null;
      union = null;

      mouza = null;
    });
  }

  // =========================================
  // Select District
  // =========================================

  void _onDistrictChanged(String? value) {
    if (value == null || divisionId == null) {
      return;
    }

    final selected = BangladeshLocationData.districts(
      divisionId!,
    ).firstWhere((item) => item['id'].toString() == value);

    setState(() {
      districtId = selected['id'].toString();
      district = selected['bn_name'].toString();

      upazilaId = null;
      upazila = null;

      unionId = null;
      union = null;

      mouza = null;
    });
  }

  // =========================================
  // Select Upazila
  // =========================================

  void _onUpazilaChanged(String? value) {
    if (value == null || districtId == null) {
      return;
    }

    final selected = BangladeshLocationData.upazilas(
      districtId!,
    ).firstWhere((item) => item['id'].toString() == value);

    setState(() {
      upazilaId = selected['id'].toString();
      upazila = selected['bn_name'].toString();

      unionId = null;
      union = null;

      mouza = null;
    });
  }

  // =========================================
  // Select Union
  // =========================================

  void _onUnionChanged(String? value) {
    if (value == null || upazilaId == null) {
      return;
    }

    final selected = BangladeshLocationData.unions(
      upazilaId!,
    ).firstWhere((item) => item['id'].toString() == value);

    setState(() {
      unionId = selected['id'].toString();
      union = selected['bn_name'].toString();

      mouza = null;
    });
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
              leadingIcon: Icons.arrow_back_ios_new_outlined,
              onLeadingPressed: () {
                Navigator.pop(context);
              },
              title: widget.isEditing
                  ? 'প্লট সম্পাদনা করুন'
                  : 'নতুন প্লট যোগ করুন',
            ),

            Expanded(child: _buildBody()),
          ],
        ),
      ),
    );
  }

  // =========================================
  // Body
  // =========================================

  Widget _buildBody() {
    if (_isLocationLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_locationError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.location_off_outlined,
                size: 42,
                color: Colors.blueGrey,
              ),

              const SizedBox(height: 12),

              Text(
                _locationError!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.blueGrey),
              ),

              const SizedBox(height: 16),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _isLocationLoading = true;
                    _locationError = null;
                  });

                  _loadLocationData();
                },
                child: const Text('আবার চেষ্টা করুন'),
              ),
            ],
          ),
        ),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // =====================================
          // Administrative Location
          // =====================================
          const Text(
            'প্রশাসনিক অবস্থান',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 8),

          // =====================================
          // Division
          // =====================================
          _DropdownField(
            value: divisionId,
            hint: 'বিভাগ',
            items: BangladeshLocationData.divisions
                .map(
                  (item) => DropdownItem(
                    value: item['id'].toString(),
                    label: item['bn_name'].toString(),
                  ),
                )
                .toList(),
            onChanged: _onDivisionChanged,
          ),

          const SizedBox(height: 10),

          // =====================================
          // District
          // =====================================
          _DropdownField(
            value: districtId,
            hint: 'জেলা',
            enabled: divisionId != null,
            items: divisionId == null
                ? []
                : BangladeshLocationData.districts(divisionId!)
                      .map(
                        (item) => DropdownItem(
                          value: item['id'].toString(),
                          label: item['bn_name'].toString(),
                        ),
                      )
                      .toList(),
            onChanged: _onDistrictChanged,
          ),

          const SizedBox(height: 10),

          // =====================================
          // Upazila
          // =====================================
          _DropdownField(
            value: upazilaId,
            hint: 'উপজেলা',
            enabled: districtId != null,
            items: districtId == null
                ? []
                : BangladeshLocationData.upazilas(districtId!)
                .map(
                  (item) =>
                  DropdownItem(
                    value: item['id'].toString(),
                    label: item['bn_name'].toString(),
                  ),
            )
                .toList(),
            onChanged: _onUpazilaChanged,
          ),

          const SizedBox(height: 10),

          // =====================================
          // Union
          // =====================================
          _DropdownField(
            value: unionId,
            hint: 'ইউনিয়ন',
            enabled: upazilaId != null,
            items: upazilaId == null
                ? []
                : BangladeshLocationData.unions(upazilaId!)
                      .map(
                        (item) => DropdownItem(
                          value: item['id'].toString(),
                          label: item['bn_name'].toString(),
                        ),
                      )
                      .toList(),
            onChanged: _onUnionChanged,
          ),

          const SizedBox(height: 10),

          // =====================================
          // Mouza
          // =====================================
          _DropdownField(
            value: mouza,
            hint: 'মৌজা / গ্রাম',
            enabled: unionId != null,
            items: _mouzaItems(),
            onChanged: (value) {
              setState(() {
                mouza = value;
              });
            },
          ),

          const SizedBox(height: 10),

          // =====================================
          // JL Number
          // =====================================
          _TextField(controller: jlController, hint: 'জে এল নং'),

          const SizedBox(height: 24),

          // =====================================
          // Plot Identity
          // =====================================
          const Text(
            'প্লট পরিচিতি',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              Expanded(
                child: _TextField(controller: dagController, hint: 'দাগ নং *'),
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

          _TextField(controller: ownerController, hint: 'মালিকের নাম'),

          const SizedBox(height: 24),

          // =====================================
          // Measurement
          // =====================================
          const Text(
            'জমির পরিমাপ',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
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
            _CalculationSummary(draft: draft!, onEdit: _openCalculator),

          const SizedBox(height: 24),

          // =====================================
          // Save / Update
          // =====================================
          FilledButton(
            onPressed: _savePlot,
            child: Text(
              widget.isEditing ? 'পরিবর্তন সংরক্ষণ করুন' : 'প্লট সংরক্ষণ করুন',
            ),
          ),
        ],
      ),
    );
  }

  // =========================================
  // Mouza Items
  // =========================================

  List<DropdownItem> _mouzaItems() {
    final items = <DropdownItem>[
      const DropdownItem(value: 'নমুনা মৌজা', label: 'নমুনা মৌজা'),
    ];

    // Edit করা পুরোনো Plot-এর mouza যদি
    // sample না হয়, সেটাকেও dropdown-এ রাখা হবে।
    if (mouza != null &&
        mouza!.trim().isNotEmpty &&
        !items.any((item) => item.value == mouza)) {
      items.insert(0, DropdownItem(value: mouza!, label: mouza!));
    }

    return items;
  }
}

// =============================================
// Dropdown Item
// =============================================

class DropdownItem {
  const DropdownItem({required this.value, required this.label});

  final String value;
  final String label;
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
    this.enabled = true,
  });

  final String? value;
  final String hint;
  final List<DropdownItem> items;
  final ValueChanged<String?> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final validValue = items.any((item) => item.value == value) ? value : null;

    return DropdownButtonFormField<String>(
      initialValue: validValue,
      isExpanded: true,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      items: items
          .map(
            (item) => DropdownMenuItem<String>(
              value: item.value,
              child: Text(item.label),
            ),
          )
          .toList(),
      onChanged: enabled ? onChanged : null,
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
            '${result.shotok.toStringAsFixed(2)} শতক',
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
