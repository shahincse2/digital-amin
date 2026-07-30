// import 'package:flutter/material.dart';
//
// class LandInputSection extends StatelessWidget {
//   final String title;
//   final List<TextEditingController> controllers;
//   final VoidCallback onAdd;
//   final VoidCallback onRemove;
//   final String inputMode;
//
//   const LandInputSection({
//     super.key,
//     required this.title,
//     required this.controllers,
//     required this.onAdd,
//     required this.onRemove,
//     required this.inputMode,
//   });
//
//   String _getLabelText(int index) {
//     if (inputMode == 'guniya') return 'দাগ নম্বর ${index + 1}';
//     if (inputMode == 'nol') return 'নল নম্বর ${index + 1}';
//     return 'ফুট/ফিট এর মাপ ${index + 1}';
//   }
//
//   String _getHintText() {
//     if (inputMode == 'guniya') return 'উদাহরনঃ ৩.৫';
//     if (inputMode == 'nol') return 'উদাহরনঃ ১৫';
//     return 'উদাহরনঃ ৪২.৫';
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 2,
//       child: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               title,
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.blueGrey[900],
//               ),
//             ),
//             const Divider(),
//             ListView.builder(
//               shrinkWrap: true,
//               physics: const NeverScrollableScrollPhysics(),
//               itemCount: controllers.length,
//               itemBuilder: (context, index) {
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 4.0),
//                   child: TextField(
//                     controller: controllers[index],
//                     keyboardType: const TextInputType.numberWithOptions(
//                       decimal: true,
//                     ),
//                     decoration: InputDecoration(
//                       labelText: _getLabelText(index),
//                       labelStyle: const TextStyle(color: Colors.teal),
//                       border: const OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.teal),
//                         borderRadius: BorderRadius.all(Radius.circular(12)),
//                       ),
//                       focusedBorder: const OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.teal),
//                         borderRadius: BorderRadius.all(Radius.circular(12)),
//                       ),
//                       enabledBorder: OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.blueGrey.shade700),
//                         borderRadius: BorderRadius.all(Radius.circular(12)),
//                       ),
//                       errorBorder: const OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.red),
//                         borderRadius: BorderRadius.all(Radius.circular(12)),
//                       ),
//                       focusedErrorBorder: const OutlineInputBorder(
//                         borderSide: BorderSide(color: Colors.red),
//                         borderRadius: BorderRadius.all(Radius.circular(12)),
//                       ),
//                       errorStyle: const TextStyle(color: Colors.red),
//                       hintText: _getHintText(),
//                       hintStyle: const TextStyle(fontSize: 14, color: Colors.grey),
//                       contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 12,
//                         vertical: 10,
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 if (controllers.length > 1)
//                   TextButton.icon(
//                     onPressed: onRemove,
//                     icon: const Icon(Icons.remove_circle, color: Colors.red),
//                     label: const Text(
//                       'বাদ দিন',
//                       style: TextStyle(color: Colors.red),
//                     ),
//                   ),
//                 TextButton.icon(
//                   onPressed: onAdd,
//                   icon: const Icon(Icons.add_circle, color: Colors.teal),
//                   label: const Text(
//                     'আরেকটি আইল যোগ',
//                     style: TextStyle(color: Colors.teal),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }