import 'package:flutter/widgets.dart';

/// অ্যাপের সব ওয়িজেট একবার আবার আঁকায়, কোনো স্টেট (ট্যাব, লেখা, পাতা) না হারিয়ে।
///
/// অঙ্কের স্টাইল বদলালে `.localized` লেখাগুলো নতুন অঙ্কে দেখাতে এটা লাগে,
/// কারণ সেগুলো কোনো provider দেখে না। (Flutter hot reload-ও এই পদ্ধতিই নেয়।)
void rebuildWholeApp() {
  void rebuild(Element element) {
    element.markNeedsBuild();
    element.visitChildren(rebuild);
  }

  final root = WidgetsBinding.instance.rootElement;
  if (root != null) rebuild(root);
}
