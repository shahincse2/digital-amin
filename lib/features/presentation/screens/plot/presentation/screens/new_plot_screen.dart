import 'package:digital_amin/core/clock/clock_provider.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../shared/utils/app_snack_bar.dart';
import '../../../../../../shared/widgets/app_bar_widget.dart';
import '../../../calculator/screens/calculator_screen.dart';
import '../../domain/entities/plot.dart';
import '../../models/plot_draft.dart';
import '../models/plot_form_controllers.dart';
import '../providers/new_plot_form_provider.dart';
import '../providers/plot_providers.dart';
import '../utils/new_plot_builder.dart';
import '../widgets/new_plot_body.dart';
import '../widgets/new_plot_location_error.dart';

class NewPlotScreen extends ConsumerStatefulWidget {
  const NewPlotScreen({super.key, this.initialDraft, this.editingPlot});

  final PlotDraft? initialDraft;
  final Plot? editingPlot;

  @override
  ConsumerState<NewPlotScreen> createState() => _NewPlotScreenState();
}

class _NewPlotScreenState extends ConsumerState<NewPlotScreen> {
  late final _args = NewPlotArgs(
    initialDraft: widget.initialDraft,
    editingPlot: widget.editingPlot,
  );
  late final _provider = newPlotFormProvider(_args);
  late final _controllers = PlotFormControllers(_args.startDraft);

  @override
  void dispose() {
    _controllers.dispose();
    super.dispose();
  }

  Future<void> _openCalculator() async {
    final state = ref.read(_provider).value;
    if (state == null) return;

    final result = await Navigator.push<PlotDraft>(
      context,
      MaterialPageRoute(
        builder: (_) => CalculatorScreen(
          initialPlotDraft: NewPlotBuilder.draft(state, _controllers.texts),
        ),
      ),
    );
    if (!mounted || result == null) return;

    _controllers.setFrom(result);
    ref.read(_provider.notifier).applyDraft(result);
  }

  Future<void> _savePlot() async {
    final state = ref.read(_provider).value;
    if (state == null) return;

    final texts = _controllers.texts;
    final message = NewPlotBuilder.validate(state, texts);
    if (message != null) {
      AppSnackBar.show(context, message);
      return;
    }

    try {
      final plot = NewPlotBuilder.plot(
        state,
        texts,
        now: ref.read(clockProvider)(),
        editing: _args.editingPlot,
      );
      await ref.read(plotsProvider.notifier).save(plot);
      if (!mounted) return;

      AppSnackBar.show(
        context,
        _args.isEditing
            ? context.l10n.plotSavedUpdated
            : context.l10n.plotSavedNew,
      );
      Navigator.pop(context, plot);
    } catch (error, stack) {
      debugPrint('Plot save failed: $error\n$stack');
      if (!mounted) return;

      AppSnackBar.show(
        context,
        _args.isEditing
            ? context.l10n.plotUpdateFailed
            : context.l10n.plotSaveFailed,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final form = ref.watch(_provider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppBarWidget(
              leadingIcon: Icons.arrow_back_ios_new_outlined,
              onLeadingPressed: () => Navigator.pop(context),
              title: _args.isEditing
                  ? context.l10n.plotEditTitle
                  : context.l10n.plotNewTitle,
            ),
            Expanded(
              child: form.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (_, _) => NewPlotLocationError(
                  message: context.l10n.plotLocationLoadFailed,
                  onRetry: () => ref.invalidate(_provider),
                ),
                data: (state) => NewPlotBody(
                  state: state,
                  notifier: ref.read(_provider.notifier),
                  controllers: _controllers,
                  isEditing: _args.isEditing,
                  onAddMeasurement: _openCalculator,
                  onEditMeasurement: _openCalculator,
                  onSave: _savePlot,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
