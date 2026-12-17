import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/bangladesh_location_data.dart';
import '../../domain/entities/plot.dart';
import '../../models/plot_draft.dart';
import '../models/plot_location.dart';

/// প্লট ফর্ম খোলার সময়ের তথ্য। প্রতিটি ফর্ম নিজের একটি বানায়, ফলে দুটি
/// ফর্ম একই অবস্থা ভাগ করে না (`==` এখানে ইচ্ছা করেই object identity)।
final class NewPlotArgs {
  NewPlotArgs({this.initialDraft, this.editingPlot});

  final PlotDraft? initialDraft;
  final Plot? editingPlot;

  bool get isEditing => editingPlot != null;

  /// ফর্ম যে তথ্য নিয়ে শুরু হবে: সম্পাদনায় প্লটের তথ্য, নইলে খসড়া।
  PlotDraft? get startDraft {
    final plot = editingPlot;
    return plot != null ? PlotDraft.fromPlot(plot) : initialDraft;
  }
}

/// ফর্মের অবস্থা: বাছাই করা অবস্থান + ক্যালকুলেটরের পরিমাপসহ খসড়া।
/// (লেখার ঘরগুলোর মান `PlotFormControllers`-এ থাকে।)
class NewPlotFormState {
  const NewPlotFormState({required this.location, this.draft});

  final PlotLocation location;
  final PlotDraft? draft;
}

final newPlotFormProvider = AsyncNotifierProvider.autoDispose
    .family<NewPlotFormNotifier, NewPlotFormState, NewPlotArgs>(
      NewPlotFormNotifier.new,
    );

class NewPlotFormNotifier extends AsyncNotifier<NewPlotFormState> {
  NewPlotFormNotifier(this.args);

  final NewPlotArgs args;

  /// প্রশাসনিক তথ্য লোড হওয়া পর্যন্ত state "loading"; ব্যর্থ হলে "error"।
  @override
  Future<NewPlotFormState> build() async {
    try {
      await BangladeshLocationData.load();
    } catch (error, stack) {
      debugPrint('Could not load administrative data: $error\n$stack');
      rethrow;
    }
    return _fromDraft(args.startDraft);
  }

  NewPlotFormState _fromDraft(PlotDraft? draft) {
    return NewPlotFormState(
      draft: draft,
      location: PlotLocation.fromNames(
        division: draft?.division,
        district: draft?.district,
        upazila: draft?.upazila,
        union: draft?.union,
        mouza: draft?.mouza,
      ),
    );
  }

  void _changeLocation(PlotLocation Function(PlotLocation old) change) {
    final current = state.value;
    if (current == null) return;
    state = AsyncData(
      NewPlotFormState(
        draft: current.draft,
        location: change(current.location),
      ),
    );
  }

  void selectDivision(String? id) {
    if (id != null) _changeLocation((l) => l.selectDivision(id));
  }

  void selectDistrict(String? id) {
    if (id != null) _changeLocation((l) => l.selectDistrict(id));
  }

  void selectUpazila(String? id) {
    if (id != null) _changeLocation((l) => l.selectUpazila(id));
  }

  void selectUnion(String? id) {
    if (id != null) _changeLocation((l) => l.selectUnion(id));
  }

  void setMouza(String? value) => _changeLocation((l) => l.withMouza(value));

  /// ক্যালকুলেটর থেকে ফেরা খসড়া বসায় (অবস্থানও খসড়া থেকে আবার মেলানো হয়)।
  void applyDraft(PlotDraft draft) => state = AsyncData(_fromDraft(draft));
}
