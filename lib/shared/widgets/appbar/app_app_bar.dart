import 'package:digital_amin/app/theme/tokens/app_sizes.dart';
import 'package:flutter/material.dart';


class AppAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const AppAppBar({
    super.key,
    required this.title,

    this.actions,
    this.leading,
    this.centerTitle = true,
    this.showBackButton = true,
    this.backgroundColor,
    this.elevation = 0,
  });

  final String title;

  final List<Widget>? actions;

  final Widget? leading;

  final bool centerTitle;

  final bool showBackButton;

  final Color? backgroundColor;

  final double elevation;

  @override
  Size get preferredSize => const Size.fromHeight(
    AppSizes.appBarHeight,
  );

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: showBackButton,

      leading: leading,

      centerTitle: centerTitle,

      title: Text(
        title,
        style: Theme.of(context)
            .textTheme
            .titleLarge,
      ),

      actions: actions,

      elevation: elevation,

      backgroundColor:
      backgroundColor ??
          Theme.of(context)
              .colorScheme
              .surface,

      surfaceTintColor: Colors.transparent,
    );
  }
}