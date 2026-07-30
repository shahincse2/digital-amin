// import 'package:flutter/material.dart';
// import 'amin_calculator_screen.dart';
// import 'converter_screen.dart';
//
// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }
//
// class _HomeScreenState extends State<HomeScreen> {
//   int _currentIndex = 0;
//
//   final List<Widget> _screens = [
//     const AminCalculatorScreen(),
//     const ConverterScreen(),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: IndexedStack(
//         index: _currentIndex,
//         children: _screens,
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         backgroundColor: Colors.blueGrey[700],
//         currentIndex: _currentIndex,
//         selectedItemColor: Colors.white,
//         unselectedItemColor: Colors.white70,
//         type: BottomNavigationBarType.fixed,
//         onTap: (index) {
//           setState(() {
//             _currentIndex = index;
//           });
//         },
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.calculate),
//             label: 'আমিন ক্যালকুলেটর',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.autorenew),
//             label: 'একক কনভার্টার',
//           ),
//         ],
//       ),
//     );
//   }
// }