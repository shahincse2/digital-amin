import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/plot.dart';
import '../models/plot_location.dart';
import '../providers/new_plot_form_provider.dart';
import '../providers/plot_providers.dart';
import '../utils/mouza_suggestions.dart';

/// মৌজার নাম লেখার ঘর। আগের প্লটের মৌজা সাজেশন হিসেবে আসে,
/// আর সাজেশন বাছলে (বা পুরো নাম মিলে গেলে) জে.এল. নম্বর নিজে বসে যায়।
class NewPlotMouzaField extends ConsumerStatefulWidget {
  const NewPlotMouzaField({
    super.key,
    required this.location,
    required this.notifier,
    required this.jlController,
  });

  final PlotLocation location;
  final NewPlotFormNotifier notifier;
  final TextEditingController jlController;

  @override
  ConsumerState<NewPlotMouzaField> createState() => _NewPlotMouzaFieldState();
}

class _NewPlotMouzaFieldState extends ConsumerState<NewPlotMouzaField> {
  late final TextEditingController _text;
  final FocusNode _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _text = TextEditingController(text: widget.location.mouza ?? '');
    _focus.addListener(_trimOnBlur);
  }

  @override
  void didUpdateWidget(covariant NewPlotMouzaField oldWidget) {
    super.didUpdateWidget(oldWidget);
    // ইউনিয়ন বদলালে বা ড্রাফট ফিরলে বাইরে থেকে মান বদলায়।
    final external = widget.location.mouza ?? '';
    if (external != _text.text) {
      _text.text = external;
    }
  }

  @override
  void dispose() {
    _focus
      ..removeListener(_trimOnBlur)
      ..dispose();
    _text.dispose();
    super.dispose();
  }

  void _trimOnBlur() {
    if (_focus.hasFocus) return;
    final trimmed = _text.text.trim();
    if (trimmed != _text.text) {
      _text.text = trimmed;
      widget.notifier.setMouza(trimmed.isEmpty ? null : trimmed);
    }
  }

  List<MouzaSuggestion> _all() {
    final l = widget.location;
    return MouzaSuggestions.from(
      ref.watch(plotsProvider).value ?? const <Plot>[],
      district: l.district,
      upazila: l.upazila,
      union: l.union,
    );
  }

  void _onTyped(String value, List<MouzaSuggestion> all) {
    widget.notifier.setMouza(value.trim().isEmpty ? null : value);

    final match = MouzaSuggestions.exact(all, value);
    final jl = widget.jlController;
    if (match != null && match.jlNumber.isNotEmpty && jl.text.trim().isEmpty) {
      jl.text = match.jlNumber;
    }
  }

  void _pick(MouzaSuggestion item) {
    _text.text = item.name;
    widget.notifier.setMouza(item.name);
    if (item.jlNumber.isNotEmpty) {
      widget.jlController.text = item.jlNumber;
    }
    _focus.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.location.unionId != null;
    final all = _all();

    return LayoutBuilder(
      builder: (context, box) => RawAutocomplete<MouzaSuggestion>(
        textEditingController: _text,
        focusNode: _focus,
        displayStringForOption: (item) => item.name,
        optionsBuilder: (value) => enabled
            ? MouzaSuggestions.filter(all, value.text)
            : const Iterable<MouzaSuggestion>.empty(),
        onSelected: _pick,
        fieldViewBuilder: (context, text, focus, _) => TextField(
          controller: text,
          focusNode: focus,
          enabled: enabled,
          textInputAction: TextInputAction.next,
          onChanged: (value) => _onTyped(value, all),
          decoration: InputDecoration(
            hintText: context.l10n.hintMouza,
            helperText: enabled ? null : context.l10n.helperUnionFirst,
            suffixIcon: const Icon(Icons.arrow_drop_down),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        optionsViewBuilder: (context, onSelected, options) => Align(
          alignment: Alignment.topLeft,
          child: Material(
            elevation: 4,
            borderRadius: BorderRadius.circular(12),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: 240,
                maxWidth: box.maxWidth,
              ),
              child: ListView.separated(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: options.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final item = options.elementAt(index);
                  return ListTile(
                    title: Text(item.name),
                    trailing: item.jlNumber.isEmpty
                        ? null
                        : Text(context.l10n.jlLabel(item.jlNumber.localized)),
                    onTap: () => onSelected(item),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
