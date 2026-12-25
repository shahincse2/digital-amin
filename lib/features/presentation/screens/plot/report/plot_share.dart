import 'package:digital_amin/core/clock/clock_provider.dart';
import 'package:digital_amin/core/errors/app_error_logger.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/share/share_service.dart';
import 'package:digital_amin/core/utils/number_parser.dart';
import 'package:digital_amin/shared/utils/app_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../amin_profile/models/amin_profile.dart';
import '../../amin_profile/providers/amin_profile_provider.dart';
import '../../amin_profile/screens/amin_profile_screen.dart';
import '../domain/entities/plot.dart';
import 'plot_pdf_builder.dart';
import 'plot_report_builder.dart';

/// শেয়ারের ধরন।
enum PlotShareFormat { pdf, text }

enum _MissingChoice { fill, skip }

/// শেয়ার আইকনের পুরো কাজ: PDF না লেখা বেছে নেওয়া → আমিনের তথ্য দেখা → শেয়ার-শিট।
///
/// আমিনের তথ্য অসম্পূর্ণ থাকলে আগে জিজ্ঞেস করে; ইউজার তথ্য ছাড়াও শেয়ার করতে পারেন।
Future<void> sharePlot(BuildContext context, WidgetRef ref, Plot plot) async {
  final format = await _askFormat(context);
  if (format == null || !context.mounted) return;

  final l10n = context.l10n;
  final messenger = ScaffoldMessenger.of(context);
  final share = ref.read(shareServiceProvider);
  final now = ref.read(clockProvider)();

  final profile = await _readyProfile(context, ref);
  if (profile == null || !context.mounted) return;

  try {
    final report = PlotReportBuilder.build(plot, profile, now);
    switch (format) {
      case PlotShareFormat.pdf:
        await share.sharePdf(
          fileName: plotPdfFileName(plot),
          bytes: await PlotPdfBuilder.build(report),
          text: l10n.plotPdfShareText(plot.dagNumber),
        );
      case PlotShareFormat.text:
        await share.shareText(report.toText());
    }
  } on Object catch (error, stack) {
    logAppError(error, stack);
    AppSnackBar.showOn(messenger, l10n.plotPdfFailed);
  }
}

/// রিপোর্টে বসানোর আমিন-প্রোফাইল। অসম্পূর্ণ হলে ইউজারকে জিজ্ঞেস করে;
/// বাতিল করলে `null`। "তথ্য ছাড়াই" বেছে নিলে ফাঁকা প্রোফাইল দেয়।
Future<AminProfile?> _readyProfile(BuildContext context, WidgetRef ref) async {
  final profile = ref.read(aminProfileProvider);
  if (profile.isComplete) return profile;

  final choice = await _askMissing(context);
  if (choice == null || !context.mounted) return null;
  if (choice == _MissingChoice.skip) return const AminProfile();

  await Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => const AminProfileScreen()));
  if (!context.mounted) return null;

  final updated = ref.read(aminProfileProvider);
  return updated.isComplete
      ? updated
      : null; // তথ্য না দিয়ে ফিরলে আর এগোয় না।
}

Future<PlotShareFormat?> _askFormat(BuildContext context) {
  final l10n = context.l10n;
  return showModalBottomSheet<PlotShareFormat>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(
              l10n.plotShareChooseTitle,
              style: Theme.of(sheetContext).textTheme.titleMedium,
            ),
          ),
          ListTile(
            minTileHeight: 56,
            leading: const ExcludeSemantics(
              child: Icon(Icons.picture_as_pdf_outlined),
            ),
            title: Text(l10n.plotShareAsPdf),
            onTap: () => Navigator.pop(sheetContext, PlotShareFormat.pdf),
          ),
          ListTile(
            minTileHeight: 56,
            leading: const ExcludeSemantics(
              child: Icon(Icons.text_snippet_outlined),
            ),
            title: Text(l10n.plotShareAsText),
            onTap: () => Navigator.pop(sheetContext, PlotShareFormat.text),
          ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
}

Future<_MissingChoice?> _askMissing(BuildContext context) {
  final l10n = context.l10n;
  return showDialog<_MissingChoice>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(l10n.aminMissingTitle),
      content: Text(l10n.aminMissingBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, _MissingChoice.skip),
          child: Text(l10n.aminMissingSkip),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(dialogContext, _MissingChoice.fill),
          child: Text(l10n.aminMissingFill),
        ),
      ],
    ),
  );
}

/// ফাইলের নামে শুধু ইংরেজি অক্ষর ও অঙ্ক রাখা হয় (যেমন `plot_dag_85-2.pdf`)।
String plotPdfFileName(Plot plot) {
  final dag = NumberParser.normalize(
    plot.dagNumber,
  ).replaceAll(RegExp('[^0-9A-Za-z]+'), '-').replaceAll(RegExp(r'^-+|-+$'), '');
  return dag.isEmpty ? 'plot.pdf' : 'plot_dag_$dag.pdf';
}
