import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';

import '../../app/app_colors.dart';

/// পর্দার উপরের সবুজ বার।
///
/// উচ্চতা স্থির নয়: ফন্ট বড় করলে শিরোনাম পরের লাইনে নামে, কাটা পড়ে না।
class AppBarWidget extends StatelessWidget {
  const AppBarWidget({
    super.key,
    required this.title,
    this.leadingIcon,
    this.onLeadingPressed,
    this.actionIcon,
    this.onActionPressed,
    this.actionTooltip,
    this.centerTitle = false,
  });

  final String title;
  final bool centerTitle;

  final IconData? leadingIcon;
  final VoidCallback? onLeadingPressed;

  final IconData? actionIcon;
  final VoidCallback? onActionPressed;

  /// অ্যাকশন বাটনের নাম (স্ক্রিন-রিডার ও লম্বা চাপে দেখায়)।
  final String? actionTooltip;

  static const double _slot = 48;

  @override
  Widget build(BuildContext context) {
    final onPrimary = Theme.of(context).colorScheme.onPrimary;

    return Container(
      constraints: const BoxConstraints(minHeight: 56),
      color: AppColors.primaryColor,
      child: Row(
        children: [
          if (leadingIcon != null)
            IconButton(
              tooltip: context.l10n.commonBack,
              onPressed: onLeadingPressed,
              icon: Icon(leadingIcon, size: 22),
              color: onPrimary,
            )
          else
            SizedBox(width: centerTitle && actionIcon != null ? _slot : 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Semantics(
                header: true,
                child: Text(
                  title,
                  textAlign: centerTitle ? TextAlign.center : TextAlign.start,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: onPrimary,
                  ),
                ),
              ),
            ),
          ),
          if (actionIcon != null)
            IconButton(
              tooltip:
                  actionTooltip ??
                  (actionIcon == Icons.add
                      ? context.l10n.commonAddNew
                      : context.l10n.commonButton),
              onPressed: onActionPressed,
              icon: Icon(actionIcon, size: 26),
              color: onPrimary,
            )
          else
            SizedBox(width: centerTitle && leadingIcon != null ? _slot : 12),
        ],
      ),
    );
  }
}
