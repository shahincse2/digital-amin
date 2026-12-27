import 'package:flutter/widgets.dart';

import '../../converter/models/land_unit.dart';

/// একজনের ভাগের ইনপুট: লেখার ঘর + একক। ঘরটির মালিক স্ক্রিনের `State`, সে-ই `dispose` করে।
class ShareEntry {
  ShareEntry({this.unit = LandUnit.shotok});

  final TextEditingController controller = TextEditingController();
  LandUnit unit;

  void dispose() => controller.dispose();
}
