import 'package:digital_amin/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app_theme.dart';
import 'app/router/app_router.dart';
import 'core/settings/settings_provider.dart';
import 'features/presentation/screens/backup/widgets/incoming_backup_handler.dart';

class DigitalAmin extends ConsumerWidget {
  const DigitalAmin({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // সেভ করা ভাষা অ্যাপ খোলার সাথে সাথেই চালু হয়।
    final language = ref.watch(settingsProvider.select((s) => s.language));

    return MaterialApp.router(
      routerConfig: appRouter,
      builder: (context, child) =>
          IncomingBackupHandler(child: child ?? const SizedBox.shrink()),
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context).appName,
      locale: language.locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
    );
  }
}
