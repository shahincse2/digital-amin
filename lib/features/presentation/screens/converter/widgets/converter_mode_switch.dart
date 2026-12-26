import 'package:digital_amin/app/app_colors.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../../land_price/widgets/taka_sign.dart';
import '../providers/converter_mode_provider.dart';

/// দুই বড় বাটন: "একক রূপান্তর" ও "জমির মূল্য"। বাছাইটায় টিক চিহ্ন থাকে,
/// তাই শুধু রঙে বোঝা লাগে না। ফন্ট বড় হলে লেখা পরের লাইনে নামে।
class ConverterModeSwitch extends StatelessWidget {
  const ConverterModeSwitch({
    super.key,
    required this.mode,
    required this.onChanged,
  });

  final ConverterMode mode;
  final ValueChanged<ConverterMode> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _ModeButton(
              iconBuilder: (color) =>
                  Icon(Icons.import_export, color: color, size: 22),
              label: l10n.converterModeConvert,
              selected: mode == ConverterMode.convert,
              onTap: () => onChanged(ConverterMode.convert),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _ModeButton(
              iconBuilder: (color) => TakaSign(color: color),
              label: l10n.landPriceTab,
              selected: mode == ConverterMode.price,
              onTap: () => onChanged(ConverterMode.price),
            ),
          ),
        ],
      ),
    );
  }
}

class _ModeButton extends StatelessWidget {
  const _ModeButton({
    required this.iconBuilder,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final Widget Function(Color color) iconBuilder;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = selected ? AppColors.whiteColor : AppColors.primaryColor;

    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? AppColors.primaryColor : AppColors.whiteColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: AppColors.primaryColor, width: 1.5),
        ),
        child: InkWell(
          onTap: onTap,
          customBorder: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 52),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (selected) ...[
                    ExcludeSemantics(
                      child: Icon(
                        Icons.check_circle,
                        color: foreground,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 4),
                  ],
                  ExcludeSemantics(child: iconBuilder(foreground)),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: foreground,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
