import 'package:digital_amin/core/app_info/app_version_provider.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// "সংস্করণ ১.০.০" লেখা; সংখ্যা ইউজারের বেছে নেওয়া অঙ্কে দেখায়।
class AppVersionText extends ConsumerWidget {
  const AppVersionText({super.key, this.style});

  final TextStyle? style;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final version = ref.watch(appVersionProvider).value ?? '';
    // সংস্করণ পাওয়ার আগে জায়গা ফাঁকা রাখি, যাতে লেআউট নড়ে না।
    final text = version.isEmpty
        ? ' '
        : context.l10n.splashVersion(version.localized);

    return Text(text, style: style);
  }
}
