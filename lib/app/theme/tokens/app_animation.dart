import 'package:flutter/animation.dart';

abstract final class AppAnimation {
  AppAnimation._();

  static const Curve standard = Curves.easeInOut;

  static const Curve emphasized = Curves.easeInOutCubic;

  static const Curve decelerate = Curves.easeOut;

  static const Curve accelerate = Curves.easeIn;
}