import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/features/presentation/screens/calculator/screens/calculator_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/app_colors.dart';
import '../../../../app/app_scaffold.dart';
import '../../../features/presentation/screens/converter/screens/unit_converter_screen.dart';
import '../../../features/presentation/screens/home/home_screen.dart';
import '../../../features/presentation/screens/more/screens/more_screen.dart';
import '../../../features/presentation/screens/plot/presentation/screens/plot_record_screen.dart';
import '../providers/main_nav_providers.dart';

class MainBottomNavBar extends ConsumerStatefulWidget {
  const MainBottomNavBar({super.key});

  @override
  ConsumerState<MainBottomNavBar> createState() => _MainBottomNavBarState();
}

class _MainBottomNavBarState extends ConsumerState<MainBottomNavBar> {
  static const List<Widget> _screens = [
    HomeScreen(),
    CalculatorScreen(),
    PlotRecordScreen(),
    UnitConverterScreen(),
    MoreScreen(),
  ];

  /// যে ট্যাবগুলো অন্তত একবার খোলা হয়েছে। এগুলো বন্ধ হয় না, তাই ট্যাব বদলে
  /// ফিরে এলে লেখা মাপ ও স্ক্রলের জায়গা যেমন ছিল তেমনই থাকে।
  /// না-খোলা ট্যাব বানানো হয় না, তাই পুরনো ফোনে শুরুতে ধীর হয় না।
  final Set<int> _opened = {0};

  @override
  Widget build(BuildContext context) {
    final index = ref.watch(mainNavIndexProvider);
    _opened.add(index);

    return AppScaffold(
      body: IndexedStack(
        index: index,
        children: [
          for (var i = 0; i < _screens.length; i++)
            if (_opened.contains(i)) _screens[i] else const SizedBox.shrink(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: ref.read(mainNavIndexProvider.notifier).changeIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.primaryColor,
        selectedItemColor: AppColors.whiteColor,
        unselectedItemColor: AppColors.onPrimaryMuted,
        unselectedFontSize: 13,
        iconSize: 26,
        elevation: 4,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home),
            label: context.l10n.navHome,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.calculate),
            label: context.l10n.navCalculate,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.folder_copy),
            label: context.l10n.navPlot,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.import_export),
            label: context.l10n.navConvert,
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.menu),
            label: context.l10n.navMore,
          ),
        ],
      ),
    );
  }
}
