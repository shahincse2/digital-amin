import 'package:flutter/material.dart';

import '../../../app/theme/theme.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.body,

    this.appBar,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.drawer,
    this.endDrawer,
    this.backgroundColor,
    this.padding = AppInsets.screen,
    this.resizeToAvoidBottomInset = true,
    this.safeArea = true,
  });

  final PreferredSizeWidget? appBar;
  final Widget body;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final Widget? drawer;
  final Widget? endDrawer;

  final Color? backgroundColor;

  final EdgeInsetsGeometry padding;

  final bool resizeToAvoidBottomInset;
  final bool safeArea;

  @override
  Widget build(BuildContext context) {
    Widget content = Padding(
      padding: padding,
      child: body,
    );

    if (safeArea) {
      content = SafeArea(
        child: content,
      );
    }

    return Scaffold(
      backgroundColor:
      backgroundColor ?? Theme.of(context).colorScheme.surface,

      appBar: appBar,

      body: content,

      floatingActionButton: floatingActionButton,

      bottomNavigationBar: bottomNavigationBar,

      drawer: drawer,

      endDrawer: endDrawer,

      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
    );
  }
}