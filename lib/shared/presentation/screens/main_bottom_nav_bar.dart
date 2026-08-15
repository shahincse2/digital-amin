import 'package:digital_amin/features/presentation/screens/calculator/screens/calculator_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_scaffold.dart';
import '../../../../app/app_colors.dart';
import '../../../features/presentation/screens/converter/screens/unit_converter_screen.dart';
import '../../../features/presentation/screens/home/home_screen.dart';
import '../../../features/presentation/screens/more/screens/more_screen.dart';
import '../../../features/presentation/screens/plot/presentation/screens/plot_record_screen.dart';
import '../providers/main_nav_providers.dart';


class MainBottomNavBar extends StatefulWidget {
  const MainBottomNavBar({super.key});

  @override
  State<MainBottomNavBar> createState() =>
      _MainBottomNavBarState();
}

class _MainBottomNavBarState
    extends State<MainBottomNavBar> {

  final List<Widget> _screens = [
    HomeScreen(),
    CalculatorScreen(),
    PlotRecordScreen(),
    UnitConverterScreen(),
    MoreScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<MainNavProvider>(
      builder: (context, mainNavProvider, child) {
        return AppScaffold(
          body: _screens[mainNavProvider.currentIndex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: mainNavProvider.currentIndex,
            onTap: mainNavProvider.changeIndex,
            type: BottomNavigationBarType.fixed,
            backgroundColor: AppColors.primaryColor,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.white60,
            showUnselectedLabels: true,
            showSelectedLabels: true,
            selectedFontSize: 12,
            unselectedFontSize: 12,
            iconSize: 24,
            elevation: 4,
            items: const [
              BottomNavigationBarItem(
                  icon: Icon(Icons.home),
                  label: "Home"),
              BottomNavigationBarItem(
                icon: Icon(Icons.calculate),
                label: "Calculator",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.folder_copy),
                label: "Plot",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.import_export),
                label: "Converter",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.menu),
                label: "More",
              ),
            ],
          ),
        );
      },
    );
  }
}