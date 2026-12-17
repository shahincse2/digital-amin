import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/app/app_scaffold.dart';
import 'package:digital_amin/shared/utils/app_snack_bar.dart';
import 'package:digital_amin/shared/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/plot.dart';
import '../widgets/plot_detail_header.dart';
import '../widgets/plot_detail_info_sections.dart';
import '../widgets/plot_detail_result.dart';
import '../widgets/plot_detail_section.dart';
import '../widgets/plot_measurement_info.dart';
import 'new_plot_screen.dart';

/// একটি প্লটের সম্পূর্ণ তথ্য। এডিট করলে নতুন তথ্য এখানেই দেখানো হয়।
class PlotDetailsScreen extends StatefulWidget {
  const PlotDetailsScreen({super.key, required this.plot});

  final Plot plot;

  @override
  State<PlotDetailsScreen> createState() => _PlotDetailsScreenState();
}

class _PlotDetailsScreenState extends State<PlotDetailsScreen> {
  late Plot plot = widget.plot;

  Future<void> _editPlot() async {
    final updated = await Navigator.push<Plot>(
      context,
      MaterialPageRoute(builder: (_) => NewPlotScreen(editingPlot: plot)),
    );
    if (!mounted || updated == null) return;

    setState(() => plot = updated);
    AppSnackBar.show(context, context.l10n.plotUpdated);
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              children: [
                AppBarWidget(
                  leadingIcon: Icons.arrow_back_ios_new_outlined,
                  onLeadingPressed: () => Navigator.pop(context),
                  title: context.l10n.plotDetailsTitle,
                ),
                // AppBarWidget-এ action নেই, তাই এডিট বাটন উপরে বসানো।
                Positioned(
                  right: 4,
                  top: 0,
                  bottom: 0,
                  child: IconButton(
                    onPressed: _editPlot,
                    tooltip: context.l10n.commonEdit,
                    constraints: const BoxConstraints(
                      minWidth: 48,
                      minHeight: 48,
                    ),
                    icon: Icon(
                      Icons.edit_outlined,
                      color: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PlotDetailHeader(plot: plot),
                    const SizedBox(height: 12),
                    PlotDetailSection(
                      title: context.l10n.plotSectionAdmin,
                      icon: Icons.location_on_outlined,
                      child: PlotAdministrativeInfo(plot: plot),
                    ),
                    const SizedBox(height: 12),
                    PlotDetailSection(
                      title: context.l10n.plotSectionIdentity,
                      icon: Icons.landscape_outlined,
                      child: PlotIdentityInfo(plot: plot),
                    ),
                    const SizedBox(height: 12),
                    PlotDetailSection(
                      title: context.l10n.plotSectionMeasurement,
                      icon: Icons.straighten_outlined,
                      child: PlotMeasurementInfo(plot: plot),
                    ),
                    const SizedBox(height: 12),
                    PlotDetailSection(
                      title: context.l10n.resultTitle,
                      icon: Icons.calculate_outlined,
                      child: PlotCalculationResult(plot: plot),
                    ),
                    const SizedBox(height: 20),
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
