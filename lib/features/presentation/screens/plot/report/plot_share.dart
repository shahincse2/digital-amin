import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/number_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/entities/plot.dart';
import 'plot_report_builder.dart';
import 'report_share.dart';

export 'report_share.dart' show PlotShareFormat;

/// প্লটের শেয়ার আইকনের কাজ: রিপোর্ট বানিয়ে [shareReport]-এ দেয়।
Future<void> sharePlot(BuildContext context, WidgetRef ref, Plot plot) {
  return shareReport(
    context,
    ref,
    build: (profile, now) => PlotReportBuilder.build(plot, profile, now),
    pdfFileName: plotPdfFileName(plot),
    pdfShareText: context.l10n.plotPdfShareText(plot.dagNumber),
  );
}

/// ফাইলের নামে শুধু ইংরেজি অক্ষর ও অঙ্ক রাখা হয় (যেমন `plot_dag_85-2.pdf`)।
String plotPdfFileName(Plot plot) {
  final dag = NumberParser.normalize(
    plot.dagNumber,
  ).replaceAll(RegExp('[^0-9A-Za-z]+'), '-').replaceAll(RegExp(r'^-+|-+$'), '');
  return dag.isEmpty ? 'plot.pdf' : 'plot_dag_$dag.pdf';
}
