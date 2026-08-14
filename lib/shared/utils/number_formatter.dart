class NumberFormatter {
  const NumberFormatter._();

  static String shotok(double value) {
    return value.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '');
  }
}
