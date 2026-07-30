// import 'package:digital_amin/utils/converter_helper.dart';
// import 'package:flutter/material.dart';
//
// class ConverterScreen extends StatefulWidget {
//   const ConverterScreen({super.key});
//
//   @override
//   State<ConverterScreen> createState() => _ConverterScreenState();
// }
//
// class _ConverterScreenState extends State<ConverterScreen> {
//   final TextEditingController _inputController = TextEditingController();
//   String _selectedUnit = 'shatak';
//   Map<String, double> _convertedResults = {};
//   double _currentSqFt = 0.0;
//
//   @override
//   void initState() {
//     super.initState();
//     _calculateConversion(_inputController.text);
//   }
//
//   void _calculateConversion(String text) {
//     double? inputValue = double.tryParse(text);
//     if (inputValue == null || inputValue <= 0) {
//       setState(() {
//         _currentSqFt = 0.0;
//         _convertedResults = ConverterHelper.convertAll(_selectedUnit, 0.0);
//       });
//       return;
//     }
//
//     setState(() {
//       _currentSqFt = ConverterHelper.convertToSqFt(_selectedUnit, inputValue);
//       _convertedResults = ConverterHelper.convertAll(_selectedUnit, inputValue);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('ভূমি একক রূপান্তরকারী', style: TextStyle(color: Colors.white, fontSize: 18)),
//         backgroundColor: Colors.blueGrey[800],
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             Card(
//               elevation: 3,
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text('ইউনিট এবং পরিমাণ নির্বাচন করুন:', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
//                     const SizedBox(height: 10),
//                     DropdownButtonFormField<String>(
//                       initialValue: _selectedUnit,
//                       decoration: InputDecoration(
//
//
//                         border: OutlineInputBorder(
//                           borderSide: BorderSide(color: Colors.teal),
//                           borderRadius: BorderRadius.all(Radius.circular(12)),
//                         ),
//                         focusedBorder: OutlineInputBorder(
//                           borderSide: BorderSide(color: Colors.teal),
//                           borderRadius: BorderRadius.all(Radius.circular(12)),
//                         ),
//                         enabledBorder: OutlineInputBorder(
//                           borderSide: BorderSide(color: Colors.blueGrey.shade700),
//                           borderRadius: BorderRadius.all(Radius.circular(12)),
//                         ),
//                         errorBorder: OutlineInputBorder(
//                           borderSide: BorderSide(color: Colors.red),
//                           borderRadius: BorderRadius.all(Radius.circular(12)),
//                         ),
//                         focusedErrorBorder: OutlineInputBorder(
//                           borderSide: BorderSide(color: Colors.red),
//                           borderRadius: BorderRadius.all(Radius.circular(12)),
//                         ),
//                         errorStyle: TextStyle(color: Colors.red),
//                         hintText: 'উদাহরনঃ ৩.৫',
//                         hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
//                         contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//                       ),
//                       items: ConverterHelper.unitNames.entries.map((entry) {
//                         return DropdownMenuItem<String>(
//                           value: entry.key,
//                           child: Text(entry.value),
//                         );
//                       }).toList(),
//                       onChanged: (value) {
//                         if (value != null) {
//                           setState(() {
//                             _selectedUnit = value;
//                           });
//                           _calculateConversion(_inputController.text);
//                         }
//                       },
//                     ),
//                     const SizedBox(height: 12),
//                     TextField(
//                       controller: _inputController,
//                       keyboardType: const TextInputType.numberWithOptions(decimal: true),
//                       decoration: InputDecoration(
//                         labelText: 'পরিমাণ ইনপুট দিন',
//                         border: const OutlineInputBorder(
//                           borderSide: BorderSide(color: Colors.teal),
//                           borderRadius: BorderRadius.all(Radius.circular(12)),
//                         ),
//                         focusedBorder: const OutlineInputBorder(
//                           borderSide: BorderSide(color: Colors.teal),
//                           borderRadius: BorderRadius.all(Radius.circular(12)),
//                         ),
//                         enabledBorder: OutlineInputBorder(
//                           borderSide: BorderSide(color: Colors.blueGrey.shade700),
//                           borderRadius: BorderRadius.all(Radius.circular(12)),
//                         ),
//                         errorBorder: const OutlineInputBorder(
//                           borderSide: BorderSide(color: Colors.red),
//                           borderRadius: BorderRadius.all(Radius.circular(12)),
//                         ),
//                         focusedErrorBorder: const OutlineInputBorder(
//                           borderSide: BorderSide(color: Colors.red),
//                           borderRadius: BorderRadius.all(Radius.circular(12)),
//                         ),
//                         errorStyle: const TextStyle(color: Colors.red),
//                         hintText: 'উদাহরনঃ ১, ৫.৫, ১০',
//                         hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
//                       ),
//                       onChanged: _calculateConversion,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(height: 15),
//             const Text(
//               '🔄 রূপান্তরিত ফলাফল (বিস্তারিত দেখতে ট্যাপ করুন):',
//               style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.blueGrey),
//             ),
//             const SizedBox(height: 10),
//             Expanded(
//               child: ListView.builder(
//                 itemCount: ConverterHelper.unitNames.length,
//                 itemBuilder: (context, index) {
//                   String unitKey = ConverterHelper.unitNames.keys.elementAt(index);
//                   String? unitName = ConverterHelper.unitNames[unitKey];
//                   double unitValue = _convertedResults[unitKey] ?? 0.0;
//                   bool isCurrentInputUnit = unitKey == _selectedUnit;
//
//                   return Card(
//                     color: isCurrentInputUnit ? Colors.teal[50] : Colors.white,
//                     elevation: isCurrentInputUnit ? 2 : 1,
//                     margin: const EdgeInsets.symmetric(vertical: 4),
//                     child: Theme(
//                       data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
//                       child: ExpansionTile(
//                         shape: const Border(),
//                         title: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text(
//                               unitName ?? '',
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 fontWeight: isCurrentInputUnit ? FontWeight.bold : FontWeight.normal,
//                                 color: isCurrentInputUnit ? Colors.teal[800] : Colors.black87,
//                               ),
//                             ),
//                             Text(
//                               unitValue == 0.0
//                                   ? '০.০০'
//                                   : unitValue.toStringAsFixed(unitKey == 'acre' || unitKey == 'hectare' ? 4 : 2),
//                               style: TextStyle(
//                                 fontSize: 15,
//                                 fontWeight: FontWeight.bold,
//                                 color: isCurrentInputUnit ? Colors.teal[900] : Colors.black,
//                               ),
//                             ),
//                           ],
//                         ),
//                         children: [
//                           Padding(
//                             padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 14.0),
//                             child: Container(
//                               width: double.infinity,
//                               padding: const EdgeInsets.all(10),
//                               decoration: BoxDecoration(
//                                 color: isCurrentInputUnit ? Colors.teal[100]!.withValues(alpha: 0.5) : Colors.grey[100],
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: Row(
//                                 children: [
//                                   const Icon(Icons.analytics_outlined, size: 16, color: Colors.blueGrey),
//                                   const SizedBox(width: 8),
//                                   Expanded(
//                                     child: Text(
//                                       'মাঠের মাপ: ${ConverterHelper.getDetailedBreakdown(unitKey, _currentSqFt)}',
//                                       style: TextStyle(
//                                         fontSize: 13,
//                                         fontWeight: FontWeight.bold,
//                                         color: Colors.blueGrey[800],
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   @override
//   void dispose() {
//     _inputController.dispose();
//     super.dispose();
//   }
// }