/// "মৌজা" শব্দ দুইবার না এসে সুন্দরভাবে দেখানোর লেবেল।
///
/// নামে আগে থেকেই "মৌজা" থাকলে (যেমন "আমঝুপি মৌজা") আবার যোগ করে না।
String mouzaLabel(String name) {
  final text = name.trim();
  if (text.contains('মৌজা')) return text;
  return 'মৌজা $text';
}
