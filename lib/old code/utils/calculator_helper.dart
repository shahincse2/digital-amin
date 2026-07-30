// class CalculatorHelper {
//   // ফুট থেকে ইঞ্চি বানানোর নিখুঁত লজিক
//   static String convertToFeetAndInches(double totalFeet) {
//     int feet = totalFeet.floor();
//     double remainingDecimal = totalFeet - feet;
//     int inches = (remainingDecimal * 12).round();
//
//     if (inches == 12) {
//       feet += 1;
//       inches = 0;
//     }
//     return '$feet ফুট $inches ইঞ্চি';
//   }
// }