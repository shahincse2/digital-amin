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
import '../models/partition_shape.dart';
import '../models/partition_side.dart';
import '../models/quad_start.dart';
import '../models/share_entry.dart';
import '../providers/partition_history_provider.dart';
import '../services/partition_report_builder.dart';
import '../services/partition_service.dart';
import '../services/quad_geometry.dart';
import '../widgets/partition_area_check.dart';
import '../widgets/partition_result_card.dart';
import '../widgets/partition_shape_card.dart';
import '../widgets/partition_share_row.dart';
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
  final _sideA = TextEditingController();
  final _sideB = TextEditingController();
  final _sideC = TextEditingController();
  final _sideD = TextEditingController();
  final _diagonal = TextEditingController();
  final _entries = [ShareEntry(), ShareEntry()];
  LandUnit _totalUnit = LandUnit.shotok;
  PartitionSide _side = PartitionSide.width;
  PartitionShape _shape = PartitionShape.rectangle;
  QuadStart _quadStart = QuadStart.ab;
  bool _quadFlip = false;
  bool _diagonalIsBd = false;

  @override
  void dispose() {
    _total.dispose();
    _width.dispose();
    _sideA.dispose();
    _sideB.dispose();
    _sideC.dispose();
    _sideD.dispose();
    _diagonal.dispose();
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
    final a = _positive(_sideA.text);
    final b = _positive(_sideB.text);
    return PartitionRecord(
      id: ref.read(clockProvider)().microsecondsSinceEpoch.toString(),
      createdAt: ref.read(clockProvider)(),
      totalValue: total,
      totalUnit: _totalUnit,
      side: _side,
      fixedFeet: fixed != null && fixed > 0 ? fixed : null,
      shares: shares,
      shape: _shape,
      sideAFeet: a,
      sideBFeet: b,
      sideCFeet: _positive(_sideC.text),
      sideDFeet: _positive(_sideD.text),
      diagonalFeet: _positive(_diagonal.text),
      quadStart: _quadStart,
      quadFlip: _quadFlip,
      diagonalIsBd: _diagonalIsBd,
    );
  }

  /// লেখা সংখ্যা ০-র বেশি হলে সেটা, নইলে `null`।
  double? _positive(String text) {
    final value = NumberParser.tryParse(text);
    return value != null && value > 0 ? value : null;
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
      _shape = record.shape;
      final a = record.sideAFeet;
      final b = record.sideBFeet;
      _sideA.text = a == null ? '' : DecimalText.trimmed(a, digits: 10);
      _sideB.text = b == null ? '' : DecimalText.trimmed(b, digits: 10);
      _sideC.text = _text(record.sideCFeet);
      _sideD.text = _text(record.sideDFeet);
      _diagonal.text = _text(record.diagonalFeet);
      _quadStart = record.quadStart;
      _quadFlip = record.quadFlip;
      _diagonalIsBd = record.diagonalIsBd;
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

  String _text(double? value) =>
      value == null ? '' : DecimalText.trimmed(value, digits: 10);

  /// চতুর্ভুজের পাঁচটা মাপ দেওয়া আছে কি না।
  bool get _quadFilled =>
      _positive(_sideA.text) != null &&
      _positive(_sideB.text) != null &&
      _positive(_sideC.text) != null &&
      _positive(_sideD.text) != null &&
      _positive(_diagonal.text) != null;

  /// চতুর্ভুজের মাপ ভরা আছে কিন্তু আকার হয় না (যেমন কর্ণ বেশি ছোট বা বড়)।
  bool get _quadInvalid =>
      _shape == PartitionShape.quadrilateral &&
      _quadFilled &&
      _splitQuad(const PartitionService(), 1, const [0]) == null;

  /// চতুর্ভুজের মাপ ঠিক থাকলে তা থেকে ক্ষেত্রফল ও মোট জমির সঙ্গে মিল; নইলে `null`।
  Widget? _areaNote(LandConverterService converter) {
    if (_shape != PartitionShape.quadrilateral || !_quadFilled) return null;
    final measured = _quadAreaSquareFeet;
    if (measured == null) return null;
    final total = NumberParser.tryParse(_total.text);
    return PartitionAreaCheck(
      measuredSquareFeet: measured,
      totalSquareFeet: total == null || total <= 0
          ? null
          : total * converter.squareFeetPer(_totalUnit),
      unit: _totalUnit,
      converter: converter,
    );
  }

  /// পাঁচ মাপ থেকে চতুর্ভুজের ক্ষেত্রফল (বর্গফুট); আকার না হলে `null`।
  double? get _quadAreaSquareFeet {
    try {
      final ab = _positive(_sideA.text) ?? 0;
      final bc = _positive(_sideC.text) ?? 0;
      final cd = _positive(_sideB.text) ?? 0;
      final da = _positive(_sideD.text) ?? 0;
      final given = _positive(_diagonal.text) ?? 0;
      return QuadGeometry.of(
        ab: ab,
        bc: bc,
        cd: cd,
        da: da,
        diagonal: _diagonalIsBd
            ? QuadGeometry.acFromBd(ab: ab, bc: bc, cd: cd, da: da, bd: given)
            : given,
      ).areaSquareFeet;
    } on ArgumentError {
      return null;
    }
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

    const service = PartitionService();
    final totalSqft = total * converter.squareFeetPer(_totalUnit);
    if (_shape == PartitionShape.quadrilateral && _quadFilled) {
      final quad = _splitQuad(service, totalSqft, shares);
      if (quad != null) return quad;
    }

    // ট্রাপিজিয়াম/ত্রিভুজে দরকারি মাপ দেওয়া হলে সেই মাপে কাটা হয়।
    final a = _positive(_sideA.text);
    final b = _positive(_sideB.text);
    if (_shape == PartitionShape.triangle && b != null) {
      return service.splitTapered(
        totalSquareFeet: totalSqft,
        shareSquareFeet: shares,
        sideBFeet: b,
      );
    }
    if (_shape == PartitionShape.trapezoid && a != null && b != null) {
      return service.splitTapered(
        totalSquareFeet: totalSqft,
        shareSquareFeet: shares,
        sideAFeet: a,
        sideBFeet: b,
      );
    }

    final width = _shape == PartitionShape.rectangle
        ? _positive(_width.text)
        : null;
    return service.split(
      totalSquareFeet: totalSqft,
      shareSquareFeet: shares,
      widthFeet: width,
    );
  }

  PartitionResult? _splitQuad(
    PartitionService service,
    double totalSqft,
    List<double> shares,
  ) {
    try {
      return service.splitQuadrilateral(
        totalSquareFeet: totalSqft,
        shareSquareFeet: shares,
        ab: _positive(_sideA.text) ?? 0,
        bc: _positive(_sideC.text) ?? 0,
        cd: _positive(_sideB.text) ?? 0,
        da: _positive(_sideD.text) ?? 0,
        diagonal: _positive(_diagonal.text) ?? 0,
        start: _quadStart,
        flip: _quadFlip,
        diagonalIsBd: _diagonalIsBd,
      );
    } on ArgumentError {
      return null;
    }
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
            actionIcon: Icons.history,
            actionTooltip: l10n.partitionSavedList,
            onActionPressed: () => unawaited(_openSaved()),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                  PartitionShapeCard(
                    shape: _shape,
                    onShapeChanged: (shape) => setState(() => _shape = shape),
                    side: _side,
                    onSideChanged: (side) => setState(() => _side = side),
                    width: _width,
                    sideA: _sideA,
                    sideB: _sideB,
                    sideC: _sideC,
                    sideD: _sideD,
                    diagonal: _diagonal,
                    isInvalid: _quadInvalid,
                    diagonalIsBd: _diagonalIsBd,
                    onDiagonalChanged: (value) =>
                        setState(() => _diagonalIsBd = value),
                    quadFlip: _quadFlip,
                    onQuadFlipChanged: (value) =>
                        setState(() => _quadFlip = value),
                    quadStart: _quadStart,
                    onQuadStartChanged: (value) =>
                        setState(() => _quadStart = value),
                    areaNote: _areaNote(converter),
                    onChanged: _refresh,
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
