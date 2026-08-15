import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../shared/utils/app_snack_bar.dart';
import '../../../../../../shared/widgets/app_bar_widget.dart';

import '../../../calculator/screens/calculator_screen.dart';

import '../../domain/entities/plot.dart';
import '../../models/plot_draft.dart';

import '../controllers/new_plot_controller.dart';
import '../providers/plot_provider.dart';
import '../widgets/new_plot_body.dart';

class NewPlotScreen extends StatefulWidget {
  const NewPlotScreen({
    super.key,
    this.initialDraft,
    this.editingPlot,
  });

  final PlotDraft? initialDraft;
  final Plot? editingPlot;

  bool get isEditing => editingPlot != null;

  @override
  State<NewPlotScreen> createState() => _NewPlotScreenState();
}

class _NewPlotScreenState extends State<NewPlotScreen> {
  late final NewPlotController controller;

  @override
  void initState() {
    super.initState();

    controller = NewPlotController(
      initialDraft: widget.initialDraft,
      editingPlot: widget.editingPlot,
    );

    controller.loadLocationData();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  // =========================================
  // Calculator
  // =========================================

  Future<void> _openCalculator() async {
    final result = await Navigator.push<PlotDraft>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            CalculatorScreen(
              initialPlotDraft: controller.buildDraft(),
            ),
      ),
    );

    if (!mounted || result == null) {
      return;
    }

    controller.updateDraft(result);
  }

  // =========================================
  // Save / Update
  // =========================================

  Future<void> _savePlot() async {
    final message = controller.validate();

    if (message != null) {
      AppSnackBar.show(context, message);
      return;
    }

    try {
      final provider = context.read<PlotProvider>();

      final plot = await controller.savePlot(provider);

      if (!mounted) return;

      AppSnackBar.show(
        context,
        widget.isEditing
            ? 'প্লটের তথ্য সফলভাবে আপডেট করা হয়েছে।'
            : 'প্লট সফলভাবে সংরক্ষণ করা হয়েছে।',
      );

      Navigator.pop(context, plot);
    } catch (_) {
      if (!mounted) return;

      AppSnackBar.show(
        context,
        widget.isEditing
            ? 'প্লট আপডেট করা যায়নি।'
            : 'প্লট সংরক্ষণ করা যায়নি।',
      );
    }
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
              onLeadingPressed: () => Navigator.pop(context),
              title: widget.isEditing
                  ? 'প্লট সম্পাদনা করুন'
                  : 'নতুন প্লট যোগ করুন',
            ),

            Expanded(
              child: AnimatedBuilder(
                animation: controller,
                builder: (_, __) {
                  return NewPlotBody(
                    controller: controller,
                    isEditing: widget.isEditing,
                    onAddMeasurement: _openCalculator,
                    onEditMeasurement: _openCalculator,
                    onSave: _savePlot,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}