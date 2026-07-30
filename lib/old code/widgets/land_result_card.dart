// import 'package:digital_amin/utils/calculator_helper.dart';
// import 'package:flutter/material.dart';
//
// class LandResultCard extends StatelessWidget {
//   final List<double> calculatedLengthsFeet;
//   final List<double> calculatedWidthsFeet;
//   final double totalSqFeet;
//   final double totalShatak;
//
//   const LandResultCard({
//     super.key,
//     required this.calculatedLengthsFeet,
//     required this.calculatedWidthsFeet,
//     required this.totalSqFeet,
//     required this.totalShatak,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     double totalSqNol = totalSqFeet / 36.0;
//
//     return Card(
//       color: Colors.teal[50],
//       elevation: 4,
//       shape: RoundedRectangleBorder(
//         side: BorderSide(color: Colors.teal[400]!, width: 2),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   '--- মাঠ পর্যায়ের রিপোর্ট ---',
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.teal[800]),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 12),
//
//             const Text('📏 দৈর্ঘ্যের আইল সমূহ:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey)),
//             const SizedBox(height: 5),
//             for (int i = 0; i < calculatedLengthsFeet.length; i++) ...[
//               _buildResultRow('দৈর্ঘ্য ${i + 1} (দশমিক ফুট):', '${calculatedLengthsFeet[i].toStringAsFixed(2)} ফুট'),
//               _buildResultRow('দৈর্ঘ্য ${i + 1} (ফুট ও ইঞ্চি):', CalculatorHelper.convertToFeetAndInches(calculatedLengthsFeet[i])),
//               if (i < calculatedLengthsFeet.length - 1) const Divider(color: Colors.teal, thickness: 0.2),
//             ],
//
//             const Divider(color: Colors.teal, thickness: 1),
//
//             const Text('📐 প্রস্থের আইল সমূহ:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blueGrey)),
//             const SizedBox(height: 5),
//             for (int i = 0; i < calculatedWidthsFeet.length; i++) ...[
//               _buildResultRow('প্রস্থ ${i + 1} (দশমিক ফুট):', '${calculatedWidthsFeet[i].toStringAsFixed(2)} ফুট'),
//               _buildResultRow('প্রস্থ ${i + 1} (ফুট ও ইঞ্চি):', CalculatorHelper.convertToFeetAndInches(calculatedWidthsFeet[i])),
//               if (i < calculatedWidthsFeet.length - 1) const Divider(color: Colors.teal, thickness: 0.2),
//             ],
//
//             const Divider(color: Colors.teal, thickness: 1.5),
//
//             // ৩. মোট ক্ষেত্রফল, শতক এবং নতুন বর্গ নলের হিসাব
//             _buildResultRow('মোট ক্ষেত্রফল:', '${totalSqFeet.toStringAsFixed(2)} বর্গফুট'),
//             _buildResultRow('মোট জমির পরিমাণ (নল):', '${totalSqNol.toStringAsFixed(2)} বর্গ নল (৪ হাত)'),
//             const Divider(color: Colors.teal, thickness: 1.5),
//             _buildResultRow(
//                 'মোট জমির পরিমাণ:',
//                 '${totalShatak.toStringAsFixed(3)} শতক',
//                 isBold: true,
//                 textColor: Colors.red[800]
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildResultRow(String title, String value, {bool isBold = false, Color? textColor}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4.0),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(title, style: TextStyle(fontSize: 14, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
//           Text(value, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: textColor ?? Colors.black87)),
//         ],
//       ),
//     );
//   }
// }