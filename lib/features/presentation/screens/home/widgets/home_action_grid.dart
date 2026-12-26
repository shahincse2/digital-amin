import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/app/app_colors.dart';
import 'package:flutter/material.dart';

import '../../land_price/widgets/taka_sign.dart';

/// হোমের পাঁচটি বড় বাটন: নতুন হিসাব, প্লট রেকর্ড, একক রূপান্তর, ইতিহাস
/// এবং নিচে পুরো প্রস্থে জমির মূল্য।
///
/// প্রতিটি সারির দুই বাটন সমান উচ্চতার। ফন্ট বড় হলে বাটন নিজে লম্বা হয়,
/// লেখা কাটা পড়ে না বা overflow হয় না।
class HomeActionGrid extends StatelessWidget {
  const HomeActionGrid({
    super.key,
    required this.onCalculate,
    required this.onPlots,
    required this.onConvert,
    required this.onHistory,
    required this.onPrice,
  });

  final VoidCallback onCalculate;
  final VoidCallback onPlots;
  final VoidCallback onConvert;
  final VoidCallback onHistory;
  final VoidCallback onPrice;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _row(
          _ActionCard(
            icon: _icon(Icons.calculate_outlined),
            label: context.l10n.newCalculation,
            onTap: onCalculate,
          ),
          _ActionCard(
            icon: _icon(Icons.folder_copy_outlined),
            label: context.l10n.plotRecords,
            onTap: onPlots,
          ),
        ),
        const SizedBox(height: 12),
        _row(
          _ActionCard(
            icon: _icon(Icons.import_export_outlined),
            label: context.l10n.unitConverter,
            onTap: onConvert,
          ),
          _ActionCard(
            icon: _icon(Icons.history),
            label: context.l10n.history,
            onTap: onHistory,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: _ActionCard(
            icon: const TakaSign(color: AppColors.whiteColor, size: 44),
            label: context.l10n.landPriceTab,
            onTap: onPrice,
          ),
        ),
      ],
    );
  }

  Widget _icon(IconData data) =>
      Icon(data, color: AppColors.whiteColor, size: 44);

  Widget _row(Widget left, Widget right) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: left),
          const SizedBox(width: 12),
          Expanded(child: right),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final Widget icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primaryColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 120),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ExcludeSemantics(child: icon),
                const SizedBox(height: 10),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.whiteColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
