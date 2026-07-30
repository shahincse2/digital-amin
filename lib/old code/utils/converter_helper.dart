// class ConverterHelper {
//   static const Map<String, double> unitToSqFt = {
//     'sq_ft': 1.0,
//     'shatak': 435.6,
//     'acre': 43560.0,
//     'hectare': 107639.0,
//     'bigha': 14400.0,
//     'katha': 720.0,
//     'chotak': 45.0,
//     'kani': 17280.0,
//     'gonda': 864.0,
//     'kora': 216.0,
//     'kranti': 72.0,
//     'til': 3.6,
//     'sq_nol': 36.0,
//   };
//
//   static const Map<String, String> unitNames = {
//     'sq_ft': 'বর্গফুট (Sq Feet)',
//     'shatak': 'শতক / শতাংশ / ডেসিমেল',
//     'acre': 'একর (Acre)',
//     'hectare': 'হেক্টর (Hectare)',
//     'bigha': 'বিঘা',
//     'katha': 'কাঠা',
//     'chotak': 'ছটাক',
//     'kani': 'কানি (৪০ শতক)',
//     'gonda': 'গণ্ডা',
//     'kora': 'কড়া',
//     'kranti': 'ক্রান্তি',
//     'til': 'তিল',
//     'sq_nol': 'বর্গ নল (৪ হাতের নল)',
//   };
//
//   static double convertToSqFt(String fromUnit, double value) {
//     return value * (unitToSqFt[fromUnit] ?? 1.0);
//   }
//
//   static Map<String, double> convertAll(String fromUnit, double value) {
//     double sqFt = convertToSqFt(fromUnit, value);
//     Map<String, double> results = {};
//     unitToSqFt.forEach((unit, factor) {
//       results[unit] = sqFt / factor;
//     });
//     return results;
//   }
//
//   static String getDetailedBreakdown(String unitKey, double totalSqFt) {
//     if (totalSqFt <= 0) return '০';
//
//     if (unitKey == 'sq_nol') {
//       int nol = (totalSqFt / 36.0).floor();
//       double sqft = totalSqFt % 36.0;
//       return '$nol বর্গ নল, ${sqft.toStringAsFixed(2)} বর্গফুট';
//     }
//
//     if (unitKey == 'acre' || unitKey == 'hectare') {
//       double factor = unitToSqFt[unitKey]!;
//       int mainUnit = (totalSqFt / factor).floor();
//       double rem = totalSqFt % factor;
//       int shatak = (rem / 435.6).floor();
//       double sqft = rem % 435.6;
//       String name = unitKey == 'acre' ? 'একর' : 'হেক্টর';
//       return '$mainUnit $name, $shatak শতক, ${sqft.toStringAsFixed(2)} বর্গফুট';
//     }
//     else if (unitKey == 'bigha') {
//       int bigha = (totalSqFt / 14400.0).floor();
//       double rem = totalSqFt % 14400.0;
//       int katha = (rem / 720.0).floor();
//       rem = rem % 720.0;
//       int gonda = (rem / 180.0).floor();
//       rem = rem % 180.0;
//       int kora = (rem / 45.0).floor();
//       double sqft = rem % 45.0;
//       return '$bigha বিঘা, $katha কাঠা, $gonda গণ্ডা, $kora কড়া, ${sqft.toStringAsFixed(2)} বর্গফুট';
//     }
//     else if (unitKey == 'katha') {
//       int katha = (totalSqFt / 720.0).floor();
//       double rem = totalSqFt % 720.0;
//       int gonda = (rem / 180.0).floor();
//       rem = rem % 180.0;
//       int kora = (rem / 45.0).floor();
//       double sqft = rem % 45.0;
//       return '$katha কাঠা, $gonda গণ্ডা, $kora কড়া, ${sqft.toStringAsFixed(2)} বর্গফুট';
//     }
//     else if (unitKey == 'shatak' || unitKey == 'chotak') {
//       double factor = unitToSqFt[unitKey]!;
//       int mainUnit = (totalSqFt / factor).floor();
//       double sqft = totalSqFt % factor;
//       String name = unitKey == 'shatak' ? 'শতক' : 'ছটাক';
//       return '$mainUnit $name, ${sqft.toStringAsFixed(2)} বর্গফুট';
//     }
//     else if (unitKey == 'kani' || unitKey == 'gonda' || unitKey == 'kora' || unitKey == 'kranti' || unitKey == 'til') {
//       double rem = totalSqFt;
//       int kani = 0, gonda = 0, kora = 0, kranti = 0;
//       double til = 0.0;
//
//       if (unitKey == 'kani') { kani = (rem / 17280.0).floor(); rem %= 17280.0; }
//       if (unitKey == 'kani' || unitKey == 'gonda') { gonda = (rem / 864.0).floor(); rem %= 864.0; }
//       if (unitKey == 'kani' || unitKey == 'gonda' || unitKey == 'kora') { kora = (rem / 216.0).floor(); rem %= 216.0; }
//       if (unitKey == 'kani' || unitKey == 'gonda' || unitKey == 'kora' || unitKey == 'kranti') { kranti = (rem / 72.0).floor(); rem %= 72.0; }
//       til = rem / 3.6;
//
//       List<String> parts = [];
//       if (unitKey == 'kani') parts.add('$kani কানি');
//       if (unitKey == 'kani' || unitKey == 'gonda') parts.add('$gonda গণ্ডা');
//       if (unitKey == 'kani' || unitKey == 'gonda' || unitKey == 'kora') parts.add('$kora কড়া');
//       if (unitKey == 'kani' || unitKey == 'gonda' || unitKey == 'kora' || unitKey == 'kranti') parts.add('$kranti ক্রান্তি');
//       parts.add('${til.toStringAsFixed(1)} তিল');
//
//       return parts.join(', ');
//     }
//
//     return '${totalSqFt.toStringAsFixed(2)} বর্গফুট';
//   }
// }