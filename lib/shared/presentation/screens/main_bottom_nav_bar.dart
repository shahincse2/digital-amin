import 'package:digital_amin/features/presentation/screens/calculator/screens/calculator_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/app_colors.dart';
import '../../../../app/app_strings.dart';
import '../../../../app/app_scaffold.dart';
import '../../../features/presentation/screens/converter/screens/unit_converter_screen.dart';
import '../../../features/presentation/screens/home/home_screen.dart';
import '../../../features/presentation/screens/more/screens/more_screen.dart';
import '../../../features/presentation/screens/plot/presentation/screens/plot_record_screen.dart';
import '../providers/main_nav_providers.dart';

class MainBottomNavBar extends ConsumerWidget {
  const MainBottomNavBar({super.key});

  static const List<Widget> _screens = [
    HomeScreen(),
    CalculatorScreen(),
    PlotRecordScreen(),
    UnitConverterScreen(),
    MoreScreen(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(mainNavIndexProvider);

    return AppScaffold(
      body: _screens[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: ref.read(mainNavIndexProvider.notifier).changeIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.primaryColor,
        selectedItemColor: AppColors.whiteColor,
        unselectedItemColor: AppColors.onPrimaryMuted,
        showUnselectedLabels: true,
        showSelectedLabels: true,
        selectedFontSize: 14,
        unselectedFontSize: 13,
        iconSize: 26,
        elevation: 4,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: AppStrings.navHome),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: AppStrings.navCalculate,
          ),
          BottomNavigationBarItem(icon: Icon(Icons.folder_copy), label: AppStrings.navPlot),
          BottomNavigationBarItem(
            icon: Icon(Icons.import_export),
            label: AppStrings.navConvert,
          ),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: AppStrings.navMore),
        ],
      ),
    );
  }
}
