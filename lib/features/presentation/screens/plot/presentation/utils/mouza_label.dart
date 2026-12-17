import 'package:digital_amin/core/l10n/app_l10n.dart';

/// "মৌজা" শব্দ দুইবার না এসে সুন্দরভাবে দেখানোর লেবেল।
///
/// নামে আগে থেকেই "মৌজা"/"Mouza" থাকলে (যেমন "আমঝুপি মৌজা") আবার যোগ করে না।
String mouzaLabel(String name) {
  final text = name.trim();
  if (text.contains('মৌজা') || text.toLowerCase().contains('mouza')) {
    return text;
  }
  return appL10n.mouzaLabel(text);
}
