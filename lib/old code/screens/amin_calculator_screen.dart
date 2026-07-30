// import 'package:digital_amin/widgets/land_input_section.dart';
// import 'package:digital_amin/widgets/land_result_card.dart';
// import 'package:flutter/material.dart';
//
// class AminCalculatorScreen extends StatefulWidget {
//   const AminCalculatorScreen({super.key});
//
//   @override
//   State<AminCalculatorScreen> createState() => _AminCalculatorScreenState();
// }
//
// class _AminCalculatorScreenState extends State<AminCalculatorScreen> {
//   List<TextEditingController> lengthControllers = [TextEditingController()];
//   List<TextEditingController> widthControllers = [TextEditingController()];
//
//   List<double> calculatedLengthsFeet = [];
//   List<double> calculatedWidthsFeet = [];
//
//   double totalSqFeet = 0.0;
//   double totalShatak = 0.0;
//   bool isCalculated = false;
//
//   String _selectedInputMode = 'feet';
//
//   void _onModeChanged(String newMode) {
//     if (_selectedInputMode == newMode) return;
//
//     setState(() {
//       _selectedInputMode = newMode;
//
//       for (var controller in lengthControllers) {
//         controller.dispose();
//       }
//       for (var controller in widthControllers) {
//         controller.dispose();
//       }
//
//       lengthControllers = [TextEditingController()];
//       widthControllers = [TextEditingController()];
//       calculatedLengthsFeet = [];
//       calculatedWidthsFeet = [];
//       isCalculated = false;
//     });
//   }
//
//   void calculateLand() {
//     double multiplier = 1.0;
//     if (_selectedInputMode == 'guniya') {
//       multiplier = 10.0;
//     } else if (_selectedInputMode == 'nol') {
//       multiplier = 6.0;
//     }
//
//     List<double> lengthsFeet = [];
//     for (var controller in lengthControllers) {
//       double? value = double.tryParse(controller.text);
//       if (value != null) {
//         lengthsFeet.add(value * multiplier);
//       }
//     }
//
//     List<double> widthsFeet = [];
//     for (var controller in widthControllers) {
//       double? value = double.tryParse(controller.text);
//       if (value != null) {
//         widthsFeet.add(value * multiplier);
//       }
//     }
//
//     if (lengthsFeet.isEmpty || widthsFeet.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('অনুগ্রহ করে অন্তত একটি দৈর্ঘ্য ও প্রস্থের ইনপুট দিন')),
//       );
//       return;
//     }
//
//     double avgLength = lengthsFeet.reduce((a, b) => a + b) / lengthsFeet.length;
//     double avgWidth = widthsFeet.reduce((a, b) => a + b) / widthsFeet.length;
//
//     setState(() {
//       calculatedLengthsFeet = lengthsFeet;
//       calculatedWidthsFeet = widthsFeet;
//       totalSqFeet = avgLength * avgWidth;
//       totalShatak = totalSqFeet / 435.6;
//       isCalculated = true;
//     });
//   }
//
//   void resetFields() {
//     setState(() {
//       lengthControllers = [TextEditingController()];
//       widthControllers = [TextEditingController()];
//       calculatedLengthsFeet = [];
//       calculatedWidthsFeet = [];
//       isCalculated = false;
//     });
//   }
//
//   String _getGuideText() {
//     if (_selectedInputMode == 'guniya') {
//       return '💡 নির্দেশিকা: গুনিয়া বা হলুদ স্কেলের ঘন পাশের দাগের সংখ্যা সরাসরি ইনপুট দিন। অ্যাপটি স্বয়ংক্রিয়ভাবে প্রতি ১ দাগ = ১০ ফুট ধরে হিসাব করবে।';
//     } else if (_selectedInputMode == 'nol') {
//       return '💡 নির্দেশিকা: ৪ হাতের নলের সংখ্যা সরাসরি ইনপুট দিন। অ্যাপটি স্বয়ংক্রিয়ভাবে প্রতি ১ নল = ৬ ফুট ধরে হিসাব করবে।';
//     } else {
//       return '💡 নির্দেশিকা: মাপার ফিতা দিয়ে প্রাপ্ত ফুট/ফিট সরাসরি ইনপুট দিন। অ্যাপটি সরাসরি ১:১ ফুট অনুপাতে ক্ষেত্রফল হিসাব করবে।';
//     }
//   }
//
//   String _getSectionTitle(String type) {
//     if (_selectedInputMode == 'guniya') {
//       return type == 'length' ? "দৈর্ঘ্যের দাগ সংখ্যা" : "প্রস্থের দাগ সংখ্যা";
//     } else if (_selectedInputMode == 'nol') {
//       return type == 'length' ? "লম্বাতে নলের সংখ্যা" : "আড়ে নলের সংখ্যা)";
//     } else {
//       return type == 'length' ? "লম্বাতে ফুট/ফিট সংখ্যা" : "আড়ে ফুট/ফিট সংখ্যা";
//     }
//   }
//
//   @override
//   void dispose() {
//     for (var c in lengthControllers) {c.dispose();}
//     for (var c in widthControllers) {c.dispose();}
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('ডিজিটাল আমিন ক্যালকুলেটর', style: TextStyle(color: Colors.white, fontSize: 18)),
//         backgroundColor: Colors.blueGrey[800],
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(8),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             Card(
//               color: Colors.blueGrey[50],
//               child: Padding(
//                 padding: const EdgeInsets.all(8.0),
//                 child: Column(
//                   children: [
//                     const Text('পরিমাপের মাধ্যম:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
//                     const SizedBox(height: 6),
//                     SingleChildScrollView(
//                       scrollDirection: Axis.horizontal,
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                         children: [
//                           ChoiceChip(
//                             checkmarkColor: _selectedInputMode == 'feet' ? Colors.white : Colors.black,
//                             label: const Text('ফুট (ফিতা)'),
//                             selected: _selectedInputMode == 'feet',
//                             selectedColor: Colors.blueGrey[700],
//                             labelStyle: TextStyle(color: _selectedInputMode == 'feet' ? Colors.white : Colors.black),
//                             onSelected: (bool selected) {
//                               if (selected) _onModeChanged('feet');
//                             },
//                           ),
//                           const SizedBox(width: 8),
//                           ChoiceChip(
//                             checkmarkColor: _selectedInputMode == 'guniya' ? Colors.white : Colors.black,
//                             label: const Text('গুনিয়া স্কেল (দাগ)'),
//                             selected: _selectedInputMode == 'guniya',
//                             selectedColor: Colors.blueGrey[700],
//                             labelStyle: TextStyle(color: _selectedInputMode == 'guniya' ? Colors.white : Colors.black),
//                             onSelected: (bool selected) {
//                               if (selected) _onModeChanged('guniya');
//                             },
//                           ),
//                           const SizedBox(width: 8),
//                           ChoiceChip(
//                             checkmarkColor: _selectedInputMode == 'nol' ? Colors.white : Colors.black,
//                             label: const Text('নল (৪ হাত)'),
//                             selected: _selectedInputMode == 'nol',
//                             selectedColor: Colors.blueGrey[700],
//                             labelStyle: TextStyle(color: _selectedInputMode == 'nol' ? Colors.white : Colors.black),
//                             onSelected: (bool selected) {
//                               if (selected) _onModeChanged('nol');
//                             },
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//
//             Card(
//               color: Colors.orange[50],
//               child: Padding(
//                 padding: const EdgeInsets.all(8),
//                 child: Text(
//                   _getGuideText(),
//                   style: const TextStyle(fontSize: 12, color: Colors.black87),
//                 ),
//               ),
//             ),
//
//             const SizedBox(height: 10),
//
//             LandInputSection(
//               title: _getSectionTitle('length'),
//               controllers: lengthControllers,
//               inputMode: _selectedInputMode,
//               onAdd: () => setState(() => lengthControllers.add(TextEditingController())),
//               onRemove: () {
//                 if (lengthControllers.length > 1) {
//                   setState(() => lengthControllers.removeLast());
//                 }
//               },
//             ),
//
//             const SizedBox(height: 15),
//
//             LandInputSection(
//               title: _getSectionTitle('width'),
//               controllers: widthControllers,
//               inputMode: _selectedInputMode,
//               onAdd: () => setState(() => widthControllers.add(TextEditingController())),
//               onRemove: () {
//                 if (widthControllers.length > 1) {
//                   setState(() => widthControllers.removeLast());
//                 }
//               },
//             ),
//
//             const SizedBox(height: 20),
//
//             Row(
//               children: [
//                 Expanded(
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blueGrey[700],
//                       padding: const EdgeInsets.symmetric(vertical: 12),
//                     ),
//                     onPressed: calculateLand,
//                     child: const Text('হিসাব করুন', style: TextStyle(fontSize: 16, color: Colors.white)),
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.red[400],
//                     padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 32),
//                   ),
//                   onPressed: resetFields,
//                   child: const Icon(Icons.refresh, size: 26, color: Colors.white),
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: 20),
//
//             if (isCalculated)
//               LandResultCard(
//                 calculatedLengthsFeet: calculatedLengthsFeet,
//                 calculatedWidthsFeet: calculatedWidthsFeet,
//                 totalSqFeet: totalSqFeet,
//                 totalShatak: totalShatak,
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }