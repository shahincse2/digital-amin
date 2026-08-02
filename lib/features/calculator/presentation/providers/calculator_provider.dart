import 'package:digital_amin/core/core.dart';

class CalculatorProvider extends BaseProvider {

  String _length = '';
  String _width = '';

  String get length => _length;
  String get width => _width;

  void setLength(String value) {
    _length = value;
    refresh();
  }

  void setWidth(String value) {
    _width = value;
    refresh();
  }

  void clear() {
    _length = '';
    _width = '';

    refresh();
  }
}