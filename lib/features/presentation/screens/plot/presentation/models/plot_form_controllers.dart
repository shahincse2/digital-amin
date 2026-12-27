import 'package:flutter/widgets.dart';

import '../../models/plot_boundaries.dart';
import '../../models/plot_draft.dart';

/// ফর্মের লেখার ঘরগুলোর মান (ফাঁকা জায়গা কাটার আগে)।
class PlotFormTexts {
  const PlotFormTexts({
    required this.jl,
    required this.dag,
    required this.khatian,
    required this.owner,
    this.boundaries = const PlotBoundaries(),
  });

  final String jl;
  final String dag;
  final String khatian;
  final String owner;
  final PlotBoundaries boundaries;
}

/// জে.এল., দাগ, খতিয়ান, মালিক ও চৌহদ্দির ঘরের `TextEditingController`।
///
/// এগুলো পর্দার জিনিস, তাই স্ক্রিনের `State` এগুলোর মালিক ও `dispose` করে।
class PlotFormControllers {
  PlotFormControllers(PlotDraft? draft)
    : jl = TextEditingController(text: draft?.jlNumber ?? ''),
      dag = TextEditingController(text: draft?.dagNumber ?? ''),
      khatian = TextEditingController(text: draft?.khatianNumber ?? ''),
      owner = TextEditingController(text: draft?.ownerName ?? ''),
      north = TextEditingController(text: draft?.boundaries.north ?? ''),
      south = TextEditingController(text: draft?.boundaries.south ?? ''),
      east = TextEditingController(text: draft?.boundaries.east ?? ''),
      west = TextEditingController(text: draft?.boundaries.west ?? '');

  final TextEditingController jl;
  final TextEditingController dag;
  final TextEditingController khatian;
  final TextEditingController owner;
  final TextEditingController north;
  final TextEditingController south;
  final TextEditingController east;
  final TextEditingController west;

  PlotFormTexts get texts => PlotFormTexts(
    jl: jl.text,
    dag: dag.text,
    khatian: khatian.text,
    owner: owner.text,
    boundaries: PlotBoundaries(
      north: north.text,
      south: south.text,
      east: east.text,
      west: west.text,
    ),
  );

  /// ক্যালকুলেটর থেকে ফেরা খসড়ার মান ঘরগুলোতে বসায়।
  void setFrom(PlotDraft draft) {
    jl.text = draft.jlNumber ?? '';
    dag.text = draft.dagNumber ?? '';
    khatian.text = draft.khatianNumber ?? '';
    owner.text = draft.ownerName ?? '';
    north.text = draft.boundaries.north;
    south.text = draft.boundaries.south;
    east.text = draft.boundaries.east;
    west.text = draft.boundaries.west;
  }

  void dispose() {
    jl.dispose();
    dag.dispose();
    khatian.dispose();
    owner.dispose();
    north.dispose();
    south.dispose();
    east.dispose();
    west.dispose();
  }
}
