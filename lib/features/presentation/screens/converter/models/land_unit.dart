/// রূপান্তরযোগ্য জমির একক। এই ক্রমেই ফলাফলের তালিকা দেখায়।
enum LandUnit {
  squareFeet('বর্গফুট (Sq Feet)', 'বর্গফুট'),
  squareMeter('বর্গমিটার (Sq Meter)', 'বর্গমিটার'),
  squareYard('বর্গগজ (Sq Yard)', 'বর্গগজ'),
  squareHat('বর্গ হাত', 'বর্গ হাত'),
  shotok('শতক / শতাংশ / ডেসিমেল', 'শতক'),
  acre('একর (Acre)', 'একর'),
  hectare('হেক্টর (Hectare)', 'হেক্টর'),
  bigha('বিঘা', 'বিঘা'),
  katha('কাঠা', 'কাঠা'),
  chotak('ছটাক', 'ছটাক'),
  kani('কানি (১২০ বর্গ নল)', 'কানি'),
  gonda('গণ্ডা', 'গণ্ডা'),
  kora('কড়া', 'কড়া'),
  kranti('ক্রান্তি', 'ক্রান্তি'),
  til('তিল', 'তিল'),
  squareNol('বর্গ নল (৪ হাতের নল)', 'বর্গ নল'),
  squareNolEightHat('বর্গ নল (৮ হাতের নল)', 'বর্গ নল (৮ হাত)');

  const LandUnit(this.label, this.shortLabel);

  /// ড্রপডাউনে দেখানোর পূর্ণ নাম।
  final String label;

  /// ফলাফলের কার্ডে দেখানোর সংক্ষিপ্ত নাম।
  final String shortLabel;
}
