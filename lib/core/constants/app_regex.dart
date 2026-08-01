abstract final class AppRegex {
  AppRegex._();

  static final RegExp number =
  RegExp(r'^\d+(\.\d+)?$');

  static final RegExp integer =
  RegExp(r'^\d+$');

  static final RegExp bangladeshiPhone =
  RegExp(r'^(\+8801|01)[3-9]\d{8}$');

  static final RegExp email =
  RegExp(
    r'^[\w\-\.]+@([\w\-]+\.)+[\w\-]{2,4}$',
  );
}