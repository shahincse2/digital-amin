import 'package:digital_amin/shared/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';

import '../../../../../../../../../app/app_colors.dart';
import '../../../../../../app/app_scaffold.dart';
import '../../../../../../shared/utils/app_snack_bar.dart';
import '../../../../../../shared/utils/number_formatter.dart';
import '../../../calculator/widgets/result_measurement_card.dart';
import '../../domain/entities/plot.dart';
import '../screens/new_plot_screen.dart';

class PlotDetailsScreen extends StatefulWidget {
  const PlotDetailsScreen({
    super.key,
    required this.plot,
  });

  final Plot plot;

  @override
  State<PlotDetailsScreen> createState() => _PlotDetailsScreenState();
}

class _PlotDetailsScreenState extends State<PlotDetailsScreen> {
  late Plot plot;

  @override
  void initState() {
    super.initState();

    plot = widget.plot;
  }

  // =========================================
  // Edit Plot
  // =========================================

  Future<void> _editPlot() async {
    final updatedPlot = await Navigator.push<Plot>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            NewPlotScreen(
              editingPlot: plot,
            ),
      ),
    );

    if (!mounted || updatedPlot == null) {
      return;
    }

    setState(() {
      plot = updatedPlot;
    });

    AppSnackBar.show(
      context,
      'প্লটের তথ্য আপডেট হয়েছে।',
    );
  }

  // =========================================
  // Build
  // =========================================

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: SafeArea(
        child: Column(
          children: [
            // =======================================
            // App Bar
            // =======================================

            Stack(
              children: [
                AppBarWidget(
                  leadingIcon: Icons.arrow_back_ios_new_outlined,
                  onLeadingPressed: () {
                    Navigator.pop(context);
                  },
                  title: 'প্লটের বিস্তারিত',
                ),

                // Existing AppBarWidget-এ
                // actionIcon নেই।
                // তাই তার উপর Edit button বসানো হয়েছে।
                Positioned(
                  right: 4,
                  top: 0,
                  bottom: 0,
                  child: IconButton(
                    onPressed: _editPlot,
                    tooltip: 'এডিট',
                    icon: Icon(
                      Icons.edit_outlined,
                      color: Theme
                          .of(context)
                          .colorScheme
                          .onPrimary,
                    ),
                  ),
                ),
              ],
            ),

            // =======================================
            // Content
            // =======================================

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildPlotHeader(),

                    const SizedBox(height: 12),

                    _buildSection(
                      title: 'প্রশাসনিক অবস্থান',
                      icon: Icons.location_on_outlined,
                      child: _buildAdministrativeInfo(),
                    ),

                    const SizedBox(height: 12),

                    _buildSection(
                      title: 'প্লট পরিচিতি',
                      icon: Icons.landscape_outlined,
                      child: _buildPlotInfo(),
                    ),

                    const SizedBox(height: 12),

                    _buildSection(
                      title: 'পরিমাপের তথ্য',
                      icon: Icons.straighten_outlined,
                      child: _buildInputs(),
                    ),

                    const SizedBox(height: 12),

                    _buildSection(
                      title: 'হিসাবের ফলাফল',
                      icon: Icons.calculate_outlined,
                      child: _buildCalculationResult(),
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

  // =========================================
  // Plot Header
  // =========================================

  Widget _buildPlotHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withValues(
                alpha: 0.10,
              ),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.landscape_outlined,
              color: AppColors.primaryColor,
              size: 28,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            'দাগ নং ${plot.dagNumber}',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.blackColor,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            _locationText(),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              color: Colors.blueGrey,
            ),
          ),

          const SizedBox(height: 14),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withValues(
                alpha: 0.08,
              ),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              '${NumberFormatter.shotok(plot.shotok)} শতক',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================
  // Administrative Info
  // =========================================

  Widget _buildAdministrativeInfo() {
    return Column(
      children: [
        _infoRow(
          label: 'বিভাগ',
          value: plot.division,
          icon: Icons.map_outlined,
        ),

        _divider(),

        _infoRow(
          label: 'জেলা',
          value: plot.district,
          icon: Icons.location_city_outlined,
        ),

        _divider(),

        _infoRow(
          label: 'উপজেলা',
          value: plot.upazila,
          icon: Icons.apartment_outlined,
        ),

        _divider(),

        _infoRow(
          label: 'ইউনিয়ন',
          value: plot.union,
          icon: Icons.account_balance_outlined,
        ),

        _divider(),

        _infoRow(
          label: 'মৌজা / গ্রাম',
          value: plot.mouza,
          icon: Icons.home_work_outlined,
        ),

        _divider(),

        _infoRow(
          label: 'জে এল নাম্বার',
          value: plot.jlNumber,
          icon: Icons.tag_outlined,
        ),
      ],
    );
  }

  // =========================================
  // Plot Info
  // =========================================

  Widget _buildPlotInfo() {
    return Column(
      children: [
        _infoRow(
          label: 'দাগ নাম্বার',
          value: plot.dagNumber,
          icon: Icons.pin_drop_outlined,
        ),

        _divider(),

        _infoRow(
          label: 'খতিয়ান নাম্বার',
          value: _optionalValue(
            plot.khatianNumber,
          ),
          icon: Icons.description_outlined,
        ),

        _divider(),

        _infoRow(
          label: 'মালিকের নাম',
          value: _optionalValue(
            plot.ownerName,
          ),
          icon: Icons.person_outline,
        ),
      ],
    );
  }

  // =========================================
  // Measurement Info
  // =========================================

  Widget _buildInputs() {
    final length = plot.lengthInputs ?? [];
    final width = plot.widthInputs ?? [];

    if (length.isEmpty && width.isEmpty) {
      return const Text(
        'কোনো পরিমাপের তথ্য নেই',
        style: TextStyle(
          fontSize: 13,
          color: Colors.blueGrey,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (length.isNotEmpty)
          ResultMeasurementCard(
            title: 'দৈর্ঘ্য',
            inputs: length,
            measurementMethod: plot.measurementMethod,
          ),

        if (length.isNotEmpty && width.isNotEmpty)
          const SizedBox(height: 10),

        if (width.isNotEmpty)
          ResultMeasurementCard(
            title: 'প্রস্থ',
            inputs: width,
            measurementMethod: plot.measurementMethod,
          ),
      ],
    );
  }

  // =========================================
  // Calculation Result
  // =========================================

  Widget _buildCalculationResult() {
    final result = plot.calculationResult;

    if (result == null) {
      return const Padding(
        padding: EdgeInsets.symmetric(
          vertical: 10,
        ),
        child: Text(
          'হিসাবের ফলাফল পাওয়া যায়নি।',
          style: TextStyle(
            color: Colors.blueGrey,
          ),
        ),
      );
    }

    return Column(
      children: [
        _resultRow(
          label: 'বর্গফুট',
          value: _formatNumber(
            result.squareFeet,
          ),
        ),

        _divider(),

        _resultRow(
          label: 'বিঘা',
          value: _formatNumber(
            result.bigha,
          ),
        ),

        _divider(),

        _resultRow(
          label: 'কাঠা',
          value: _formatNumber(
            result.katha,
          ),
        ),

        _divider(),

        _resultRow(
          label: 'শতক',
          value: NumberFormatter.shotok(
            result.shotok,
          ),
          highlight: true,
        ),
      ],
    );
  }

  // =========================================
  // Section
  // =========================================

  Widget _buildSection({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        16,
        14,
        16,
        14,
      ),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 21,
                color: AppColors.primaryColor,
              ),

              const SizedBox(width: 8),

              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.blackColor,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          child,
        ],
      ),
    );
  }

  // =========================================
  // Info Row
  // =========================================

  Widget _infoRow({
    required String label,
    required String value,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 9,
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: Colors.blueGrey,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                color: Colors.blueGrey,
              ),
            ),
          ),

          const SizedBox(width: 12),

          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.blackColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================
  // Result Row
  // =========================================

  Widget _resultRow({
    required String label,
    required String value,
    bool highlight = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 10,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: highlight
                    ? AppColors.primaryColor
                    : Colors.blueGrey,
                fontWeight: highlight
                    ? FontWeight.w600
                    : FontWeight.normal,
              ),
            ),
          ),

          Text(
            value,
            style: TextStyle(
              fontSize: highlight ? 18 : 14,
              fontWeight: FontWeight.bold,
              color: highlight
                  ? AppColors.primaryColor
                  : AppColors.blackColor,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================
  // Divider
  // =========================================

  Widget _divider() {
    return Divider(
      height: 1,
      color: Colors.grey.shade300,
    );
  }

  // =========================================
  // Location
  // =========================================

  String _locationText() {
    final parts = <String>[];

    if (plot.mouza
        .trim()
        .isNotEmpty) {
      parts.add('মৌজা ${plot.mouza}');
    }

    if (plot.union
        .trim()
        .isNotEmpty) {
      parts.add(plot.union);
    }

    if (plot.upazila
        .trim()
        .isNotEmpty) {
      parts.add(plot.upazila);
    }

    if (plot.district
        .trim()
        .isNotEmpty) {
      parts.add(plot.district);
    }

    return parts.isEmpty
        ? 'ঠিকানা দেওয়া হয়নি'
        : parts.join(' • ');
  }

  // =========================================
  // Optional Value
  // =========================================

  String _optionalValue(String? value) {
    if (value == null || value
        .trim()
        .isEmpty) {
      return 'দেওয়া হয়নি';
    }

    return value;
  }

  // =========================================
  // Number
  // =========================================

  String _formatNumber(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }

    return value
        .toStringAsFixed(2)
        .replaceFirst(
      RegExp(r'\.?0+$'),
      '',
    );
  }
}