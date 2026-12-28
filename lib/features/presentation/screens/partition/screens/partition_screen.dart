import 'dart:async';

import 'package:digital_amin/app/app_scaffold.dart';
import 'package:digital_amin/core/clock/clock_provider.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/settings/settings_provider.dart';
import 'package:digital_amin/core/utils/decimal_text.dart';
import 'package:digital_amin/core/utils/number_parser.dart';
import 'package:digital_amin/shared/utils/app_snack_bar.dart';
import 'package:digital_amin/shared/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../converter/models/land_unit.dart';
import '../../converter/services/land_converter_service.dart';
import '../../converter/widgets/converter_unit_dropdown.dart';
import '../../land_price/widgets/land_price_card.dart';
import '../../land_price/widgets/price_number_field.dart';
import '../../plot/report/report_share.dart';
import '../models/partition_focus.dart';
import '../models/partition_record.dart';
import '../models/partition_result.dart';
import '../models/partition_side.dart';
import '../models/share_entry.dart';
import '../providers/partition_history_provider.dart';
import '../services/partition_report_builder.dart';
import '../services/partition_service.dart';
import '../widgets/partition_result_card.dart';
import '../widgets/partition_share_row.dart';
import '../widgets/partition_side_diagram.dart';
import 'partition_history_screen.dart';

/// জমির বাটোয়ারা: মোট জমি ও প্রত্যেকের ভাগ লিখলে কার কত, বাকি কত ও মিলল কি না দেখায়।
class PartitionScreen extends ConsumerStatefulWidget {
  const PartitionScreen({super.key});

  @override
  ConsumerState<PartitionScreen> createState() => _PartitionScreenState();
}

class _PartitionScreenState extends ConsumerState<PartitionScreen> {
  final _total = TextEditingController();
  final _width = TextEditingController();
  final _entries = [ShareEntry(), ShareEntry()];
  LandUnit _totalUnit = LandUnit.shotok;
  PartitionSide _side = PartitionSide.width;

  @override
  void dispose() {
    _total.dispose();
    _width.dispose();
    for (final entry in _entries) {
      entry.dispose();
    }
    super.dispose();
  }

  void _refresh() => setState(() {});

  void _add() => setState(() => _entries.add(ShareEntry(unit: _totalUnit)));

  void _remove(ShareEntry entry) {
    setState(() => _entries.remove(entry));
    // ঘরটি এই ফ্রেমে পর্দা থেকে সরে; তাই পরের ফ্রেমে dispose।
    WidgetsBinding.instance.addPostFrameCallback((_) => entry.dispose());
  }

  /// ইনপুট ঠিক থাকলে সেভ করার মতো রেকর্ড; নইলে `null`।
  PartitionRecord? _record() {
    final total = NumberParser.tryParse(_total.text);
    if (total == null || total <= 0) return null;

    final shares = <PartitionShareInput>[];
    for (final entry in _entries) {
      final value = NumberParser.tryParse(entry.controller.text);
      if (value != null) shares.add(PartitionShareInput(value, entry.unit));
    }
    if (shares.isEmpty) return null;

    final fixed = NumberParser.tryParse(_width.text);
    return PartitionRecord(
      id: ref.read(clockProvider)().microsecondsSinceEpoch.toString(),
      createdAt: ref.read(clockProvider)(),
      totalValue: total,
      totalUnit: _totalUnit,
      side: _side,
      fixedFeet: fixed != null && fixed > 0 ? fixed : null,
      shares: shares,
    );
  }

  Future<void> _save() async {
    final record = _record();
    if (record == null) return;
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;

    try {
      await ref.read(partitionHistoryProvider.notifier).add(record);
      AppSnackBar.showOn(messenger, l10n.partitionSaved);
    } on Exception {
      AppSnackBar.showOn(messenger, l10n.partitionSaveFailed);
    }
  }

  Future<void> _share(PartitionResult result, LandConverterService converter) {
    return shareReport(
      context,
      ref,
      build: (profile, now) => PartitionReportBuilder.build(
        profile: profile,
        now: now,
        result: result,
        converter: converter,
        side: _side,
        focus: _focus(),
      ),
      pdfFileName: PartitionReportBuilder.fileName,
      pdfShareText: context.l10n.reportPartitionShareText,
    );
  }

  /// সেভ করা তালিকা খোলে; কিছু বেছে নিলে তার ইনপুট এই পাতায় বসায়।
  Future<void> _openSaved() async {
    final record = await Navigator.of(context).push<PartitionRecord>(
      MaterialPageRoute(builder: (_) => const PartitionHistoryScreen()),
    );
    if (record == null || !mounted) return;
    _load(record);
  }

  void _load(PartitionRecord record) {
    final old = [..._entries];
    setState(() {
      _total.text = DecimalText.trimmed(record.totalValue, digits: 10);
      _totalUnit = record.totalUnit;
      _side = record.side;
      final fixed = record.fixedFeet;
      _width.text = fixed == null ? '' : DecimalText.trimmed(fixed, digits: 10);
      _entries
        ..clear()
        ..addAll([
          for (final share in record.shares)
            ShareEntry(unit: share.unit)
              ..controller.text = DecimalText.trimmed(share.value, digits: 10),
        ]);
    });
    // পুরোনো ঘরগুলো এই ফ্রেমে পর্দা থেকে সরে; তাই পরের ফ্রেমে dispose।
    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (final entry in old) {
        entry.dispose();
      }
    });
  }

  /// ইউজারের বাছা একক: যেসব ভাগে সংখ্যা আছে তাদের একক (ফলের ভাগের ক্রমে) ও মোট জমির একক।
  PartitionFocus _focus() => PartitionFocus(
    shares: [
      for (final entry in _entries)
        if (NumberParser.tryParse(entry.controller.text) != null) entry.unit,
    ],
    total: _totalUnit,
  );

  /// ইনপুট ঠিক থাকলে ফল; মোট জমি বা কোনো ভাগ না থাকলে `null`।
  PartitionResult? _result(LandConverterService converter) {
    final total = NumberParser.tryParse(_total.text);
    if (total == null || total <= 0) return null;

    final shares = <double>[];
    for (final entry in _entries) {
      final value = NumberParser.tryParse(entry.controller.text);
      if (value != null) {
        shares.add(value * converter.squareFeetPer(entry.unit));
      }
    }
    if (shares.isEmpty) return null;

    final width = NumberParser.tryParse(_width.text);
    return const PartitionService().split(
      totalSquareFeet: total * converter.squareFeetPer(_totalUnit),
      shareSquareFeet: shares,
      widthFeet: width != null && width > 0 ? width : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final converter = LandConverterService(
      units: ref.watch(landUnitSystemProvider),
    );
    final result = _result(converter);

    return AppScaffold(
      body: Column(
        children: [
          AppBarWidget(
            leadingIcon: Icons.arrow_back_ios_new_outlined,
            onLeadingPressed: Navigator.of(context).pop,
            title: l10n.partitionTitle,
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: TextButton.icon(
                      onPressed: () => unawaited(_openSaved()),
                      icon: const Icon(Icons.history),
                      label: Text(
                        l10n.partitionSavedList,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                  Text(
                    l10n.partitionIntro,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 12),
                  LandPriceCard(
                    title: l10n.partitionTotalTitle,
                    children: [
                      ConverterUnitDropdown(
                        value: _totalUnit,
                        onChanged: (unit) => setState(() {
                          _totalUnit = unit;
                          for (final entry in _entries) {
                            entry.unit = unit;
                          }
                        }),
                      ),
                      const SizedBox(height: 12),
                      PriceNumberField(
                        controller: _total,
                        label: l10n.partitionTotalLabel,
                        onChanged: (_) => _refresh(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  LandPriceCard(
                    title: l10n.partitionSharesTitle,
                    children: [
                      for (var i = 0; i < _entries.length; i++) ...[
                        if (i > 0) const Divider(height: 28),
                        PartitionShareRow(
                          key: ObjectKey(_entries[i]),
                          number: i + 1,
                          entry: _entries[i],
                          onChanged: _refresh,
                          onUnitChanged: (unit) =>
                              setState(() => _entries[i].unit = unit),
                          onRemove: _entries.length > 1
                              ? () => _remove(_entries[i])
                              : null,
                        ),
                      ],
                      const SizedBox(height: 14),
                      OutlinedButton.icon(
                        onPressed: _add,
                        icon: const Icon(Icons.person_add_alt_1_outlined),
                        label: Text(l10n.partitionAddShare),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(52),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  LandPriceCard(
                    title: l10n.partitionFixedTitle,
                    children: [
                      Text(
                        l10n.partitionFixedHelp,
                        style: const TextStyle(fontSize: 15),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        children: [
                          for (final side in PartitionSide.values)
                            ChoiceChip(
                              label: Text(
                                side == PartitionSide.width
                                    ? l10n.partitionSideWidth
                                    : l10n.partitionSideLength,
                                style: const TextStyle(fontSize: 16),
                              ),
                              selected: side == _side,
                              onSelected: (_) => setState(() => _side = side),
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Center(child: PartitionSideDiagram(side: _side)),
                      const SizedBox(height: 12),
                      PriceNumberField(
                        controller: _width,
                        label: _side == PartitionSide.width
                            ? l10n.partitionFixedLabelWidth
                            : l10n.partitionFixedLabelLength,
                        onChanged: (_) => _refresh(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  if (result == null)
                    Text(
                      (NumberParser.tryParse(_total.text) ?? 0) <= 0
                          ? l10n.partitionEnterTotal
                          : l10n.partitionEnterShare,
                      style: const TextStyle(fontSize: 16),
                    )
                  else ...[
                    PartitionResultCard(
                      result: result,
                      converter: converter,
                      side: _side,
                      focus: _focus(),
                    ),
                    const SizedBox(height: 14),
                    FilledButton.icon(
                      onPressed: () => unawaited(_save()),
                      icon: const Icon(Icons.save_outlined),
                      label: Text(l10n.commonSave),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                      ),
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      onPressed: () => unawaited(_share(result, converter)),
                      icon: const Icon(Icons.share_outlined),
                      label: Text(l10n.shareButton),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
