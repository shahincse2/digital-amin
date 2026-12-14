import 'package:flutter/widgets.dart';

import '../../models/plot_draft.dart';

/// ফর্মের চারটি লেখার ঘরের মান (ফাঁকা জায়গা কাটার আগে)।
class PlotFormTexts {
  const PlotFormTexts({
    required this.jl,
    required this.dag,
    required this.khatian,
    required this.owner,
  });

  final String jl;
  final String dag;
  final String khatian;
  final String owner;
}

/// জে.এল., দাগ, খতিয়ান ও মালিকের ঘরের `TextEditingController`।
///
/// এগুলো পর্দার জিনিস, তাই স্ক্রিনের `State` এগুলোর মালিক ও `dispose` করে।
class PlotFormControllers {
  PlotFormControllers(PlotDraft? draft)
    : jl = TextEditingController(text: draft?.jlNumber ?? ''),
      dag = TextEditingController(text: draft?.dagNumber ?? ''),
      khatian = TextEditingController(text: draft?.khatianNumber ?? ''),
      owner = TextEditingController(text: draft?.ownerName ?? '');

  final TextEditingController jl;
  final TextEditingController dag;
  final TextEditingController khatian;
  final TextEditingController owner;

  PlotFormTexts get texts => PlotFormTexts(
    jl: jl.text,
    dag: dag.text,
    khatian: khatian.text,
    owner: owner.text,
  );

  /// ক্যালকুলেটর থেকে ফেরা খসড়ার মান ঘরগুলোতে বসায়।
  void setFrom(PlotDraft draft) {
    jl.text = draft.jlNumber ?? '';
    dag.text = draft.dagNumber ?? '';
    khatian.text = draft.khatianNumber ?? '';
    owner.text = draft.ownerName ?? '';
  }

  void dispose() {
    jl.dispose();
    dag.dispose();
    khatian.dispose();
    owner.dispose();
  }
}
