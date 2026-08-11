enum LandUnit {
  squareFeet,
  shotok,
  acre,
  hectare,
  bigha,
  katha,
  chotak,
  kani,
  gonda,
  kora,
  kranti,
  til,
  squareNol,
}

extension LandUnitExtension on LandUnit {
  String get label {
    switch (this) {
      case LandUnit.squareFeet:
        return 'বর্গফুট (Sq Feet)';

      case LandUnit.shotok:
        return 'শতক / শতাংশ / ডেসিমেল';

      case LandUnit.acre:
        return 'একর (Acre)';

      case LandUnit.hectare:
        return 'হেক্টর (Hectare)';

      case LandUnit.bigha:
        return 'বিঘা';

      case LandUnit.katha:
        return 'কাঠা';

      case LandUnit.chotak:
        return 'ছটাক';

      case LandUnit.kani:
        return 'কানি (৪০ শতক)';

      case LandUnit.gonda:
        return 'গণ্ডা';

      case LandUnit.kora:
        return 'কড়া';

      case LandUnit.kranti:
        return 'ক্রান্তি';

      case LandUnit.til:
        return 'তিল';

      case LandUnit.squareNol:
        return 'বর্গ নল (৪ হাতের নল)';
    }
  }

  String get shortLabel {
    switch (this) {
      case LandUnit.squareFeet:
        return 'বর্গফুট';

      case LandUnit.shotok:
        return 'শতক';

      case LandUnit.acre:
        return 'একর';

      case LandUnit.hectare:
        return 'হেক্টর';

      case LandUnit.bigha:
        return 'বিঘা';

      case LandUnit.katha:
        return 'কাঠা';

      case LandUnit.chotak:
        return 'ছটাক';

      case LandUnit.kani:
        return 'কানি';

      case LandUnit.gonda:
        return 'গণ্ডা';

      case LandUnit.kora:
        return 'কড়া';

      case LandUnit.kranti:
        return 'ক্রান্তি';

      case LandUnit.til:
        return 'তিল';

      case LandUnit.squareNol:
        return 'বর্গ নল';
    }
  }
}