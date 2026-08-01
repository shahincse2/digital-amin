import 'package:flutter/material.dart';

extension BuildContextExtension on BuildContext {
  //========================
  // Theme
  //========================

  ThemeData get theme => Theme.of(this);

  ColorScheme get colorScheme => theme.colorScheme;

  TextTheme get textTheme => theme.textTheme;

  //========================
  // MediaQuery
  //========================

  MediaQueryData get mediaQuery => MediaQuery.of(this);

  Size get screenSize => mediaQuery.size;

  double get width => screenSize.width;

  double get height => screenSize.height;

  double get topPadding => mediaQuery.padding.top;

  double get bottomPadding => mediaQuery.padding.bottom;

  double get viewInsets => mediaQuery.viewInsets.bottom;

  bool get isKeyboardOpen => viewInsets > 0;

  //========================
  // Navigation
  //========================

  void pop<T extends Object?>([T? result]) {
    Navigator.of(this).pop(result);
  }

  Future<T?> push<T extends Object?>(
      Route<T> route,
      ) {
    return Navigator.of(this).push(route);
  }

  Future<T?> pushReplacement<T extends Object?, TO extends Object?>(
      Route<T> route, {
        TO? result,
      }) {
    return Navigator.of(this).pushReplacement(
      route,
      result: result,
    );
  }

  //========================
  // Focus
  //========================

  void unfocus() {
    FocusScope.of(this).unfocus();
  }

  //========================
  // Device
  //========================

  bool get isPortrait =>
      mediaQuery.orientation == Orientation.portrait;

  bool get isLandscape =>
      mediaQuery.orientation == Orientation.landscape;
}