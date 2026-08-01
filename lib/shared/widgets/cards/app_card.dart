import 'package:digital_amin/app/theme/tokens/app_border_radius.dart';
import 'package:digital_amin/app/theme/tokens/app_insets.dart';
import 'package:digital_amin/app/theme/tokens/app_shadows.dart';
import 'package:flutter/material.dart';


class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = AppInsets.card,
    this.margin = EdgeInsets.zero,
    this.backgroundColor,
    this.borderRadius = AppBorderRadius.xl,
    this.elevation = 0,
    this.border,
  });

  final Widget child;
  final VoidCallback? onTap;

  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;

  final Color? backgroundColor;

  final BorderRadius borderRadius;

  final double elevation;

  final Border? border;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: margin,
      child: Material(
        elevation: elevation,
        color: backgroundColor ?? colorScheme.surface,
        borderRadius: borderRadius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius,
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              color: backgroundColor ?? colorScheme.surface,
              borderRadius: borderRadius,
              border: border ??
                  Border.all(
                    color: colorScheme.outlineVariant,
                  ),
              boxShadow: AppShadows.sm,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}