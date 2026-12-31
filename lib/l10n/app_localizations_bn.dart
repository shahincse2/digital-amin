// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appName => 'ডিজিটাল আমিন';

  @override
  String get splashTagline => 'জমির মাপ, সহজ হিসাব';

  @override
  String get navHome => 'হোম';

  @override
  String get navCalculate => 'হিসাব';

  @override
  String get navPlot => 'প্লট';

  @override
  String get navConvert => 'রূপান্তর';

  @override
  String get navMore => 'আরও';

  @override
  String get homeTagline => 'জমির মাপ, সহজে ও নির্ভুলভাবে';

  @override
  String get newCalculation => 'নতুন হিসাব';

  @override
  String get plotRecords => 'প্লট রেকর্ড';

  @override
  String get unitConverter => 'একক রূপান্তর';

  @override
  String get history => 'ইতিহাস';

  @override
  String get recentCalculations => 'সাম্প্রতিক হিসাব';

  @override
  String get seeAll => 'সব দেখুন';

  @override
  String get noRecentCalculations => 'এখনো কোনো হিসাব করা হয়নি';

  @override
  String get noRecentCalculationsHint =>
      'উপরের \"নতুন হিসাব\" চেপে প্রথম হিসাব করুন।';

  @override
  String get more => 'আরও';

  @override
  String get recordsAndHistory => 'রেকর্ড ও ইতিহাস';

  @override
  String get measurementHistory => 'পরিমাপের ইতিহাস';

  @override
  String get favorites => 'পছন্দের তালিকা';

  @override
  String get settingsCategory => 'সেটিংস';

  @override
  String get settingsTitle => 'ভাষা ও জমির এককের ধরন';

  @override
  String get languageTitle => 'ভাষা';

  @override
  String get languageHint => 'অ্যাপ কোন ভাষায় চলবে, বেছে নিন।';

  @override
  String get languageBangla => 'বাংলা';

  @override
  String get languageBanglaDescription =>
      'অ্যাপ ও সংখ্যা বাংলায় (যেমন ১২৩.৪৫)';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageEnglishDescription =>
      'অ্যাপ ও সংখ্যা ইংরেজিতে (যেমন 123.45)';

  @override
  String get bighaTitle => 'বিঘার হিসাব';

  @override
  String get kaniTitle => 'কানির হিসাব';

  @override
  String get definitionHint => 'আপনার এলাকায় যেভাবে চলে সেটি বেছে নিন।';

  @override
  String get optionGovernment => 'সরকারি সূত্র';

  @override
  String get optionBigha33 => 'ঠিক ৩৩ শতক';

  @override
  String get optionKani40 => 'ঠিক ৪০ শতক';

  @override
  String get bighaGovernmentDescription =>
      '১ বিঘা = ১৪,৪০০ বর্গফুট (প্রায় ৩৩.০৬ শতক)';

  @override
  String get bighaShotokDescription =>
      '১ বিঘা = ৩৩ শতক = ১৪,৩৭৪.৮ বর্গফুট (৩৩,০০০ বর্গ লিংক)';

  @override
  String get kaniGovernmentDescription =>
      '১ কানি = ১২০ বর্গ নল (৮ হাতের নল) = ১৭,২৮০ বর্গফুট (প্রায় ৩৯.৬৭ শতক)';

  @override
  String get kaniShotokDescription => '১ কানি = ৪০ শতক = ১৭,৪২৪ বর্গফুট';

  @override
  String get settingsNote =>
      'পরিবর্তন নতুন হিসাব ও একক রূপান্তরে প্রযোজ্য হবে। আগে সংরক্ষিত প্লটের মান বদলাবে না। সরকারি ভূমি অফিসের রেকর্ডই চূড়ান্ত।';

  @override
  String get bannerHint => 'বিঘা ও কানির মান বদলাতে ছুঁয়ে সেটিংস খুলুন';

  @override
  String bannerText(String bigha, String kani) {
    return '১ বিঘা = $bigha বর্গফুট, ১ কানি = $kani বর্গফুট';
  }

  @override
  String get bannerChange => 'বদলান';

  @override
  String get commonBack => 'পেছনে যান';

  @override
  String get commonAddNew => 'নতুন যোগ করুন';

  @override
  String get commonButton => 'বাটন';

  @override
  String get commonClose => 'বন্ধ করুন';

  @override
  String get commonRetry => 'আবার চেষ্টা করুন';

  @override
  String get commonClear => 'মুছুন';

  @override
  String get commonEdit => 'এডিট';

  @override
  String get commonSave => 'সংরক্ষণ করুন';

  @override
  String get commonAll => 'সব';

  @override
  String get splashWait => 'একটু অপেক্ষা করুন…';

  @override
  String splashVersion(String version) {
    return 'সংস্করণ $version';
  }

  @override
  String get converterTitle => 'ভূমি একক রূপান্তরকারী';

  @override
  String get converterSelectUnit => 'ইউনিট এবং পরিমাণ নির্বাচন করুন:';

  @override
  String get converterAmountLabel => 'পরিমাণ ইনপুট দিন';

  @override
  String get converterResultsTitle =>
      'রূপান্তরিত ফলাফল (বিস্তারিত দেখতে ট্যাপ করুন):';

  @override
  String converterDetailTitle(String unit) {
    return '১ $unit এর বিস্তারিত রূপান্তর';
  }

  @override
  String get converterErrorInvalid => 'সঠিক সংখ্যা লিখুন।';

  @override
  String get converterErrorNegative => 'ঋণাত্মক সংখ্যা দেওয়া যাবে না।';

  @override
  String get converterErrorFailed => 'রূপান্তর করার সময় সমস্যা হয়েছে।';

  @override
  String get unitSquareFeet => 'বর্গফুট';

  @override
  String get unitSquareFeetShort => 'বর্গফুট';

  @override
  String get unitSquareMeter => 'বর্গমিটার';

  @override
  String get unitSquareMeterShort => 'বর্গমিটার';

  @override
  String get unitSquareYard => 'বর্গগজ';

  @override
  String get unitSquareYardShort => 'বর্গগজ';

  @override
  String get unitSquareHat => 'বর্গ হাত';

  @override
  String get unitSquareHatShort => 'বর্গ হাত';

  @override
  String get unitShotok => 'শতক / শতাংশ / ডেসিমেল';

  @override
  String get unitShotokShort => 'শতক';

  @override
  String get unitAcre => 'একর';

  @override
  String get unitAcreShort => 'একর';

  @override
  String get unitHectare => 'হেক্টর';

  @override
  String get unitHectareShort => 'হেক্টর';

  @override
  String get unitBigha => 'বিঘা';

  @override
  String get unitBighaShort => 'বিঘা';

  @override
  String get unitKatha => 'কাঠা';

  @override
  String get unitKathaShort => 'কাঠা';

  @override
  String get unitChotak => 'ছটাক';

  @override
  String get unitChotakShort => 'ছটাক';

  @override
  String get unitKani => 'কানি (১২০ বর্গ নল)';

  @override
  String get unitKaniShort => 'কানি';

  @override
  String get unitGonda => 'গণ্ডা';

  @override
  String get unitGondaShort => 'গণ্ডা';

  @override
  String get unitKora => 'কড়া';

  @override
  String get unitKoraShort => 'কড়া';

  @override
  String get unitKranti => 'ক্রান্তি';

  @override
  String get unitKrantiShort => 'ক্রান্তি';

  @override
  String get unitTil => 'তিল';

  @override
  String get unitTilShort => 'তিল';

  @override
  String get unitSquareNol => 'বর্গ নল (৪ হাতের নল)';

  @override
  String get unitSquareNolShort => 'বর্গ নল';

  @override
  String get unitSquareNolEight => 'বর্গ নল (৮ হাতের নল)';

  @override
  String get unitSquareNolEightShort => 'বর্গ নল (৮ হাত)';

  @override
  String get historyTitle => 'পরিমাপের ইতিহাস';

  @override
  String get historyEmpty => 'কোনো পরিমাপের ইতিহাস নেই';

  @override
  String get historyFilterLinked => 'যুক্ত';

  @override
  String get historyFilterNotLinked => 'যুক্ত করা হয়নি';

  @override
  String historyLinkedTo(String dag) {
    return 'দাগ নং $dag-এর সাথে যুক্ত';
  }

  @override
  String get historyNotLinked => 'যুক্ত করা হয়নি';

  @override
  String get historyFavoriteRemove => 'পছন্দের তালিকা থেকে সরান';

  @override
  String get historyFavoriteAdd => 'পছন্দের তালিকায় রাখুন';

  @override
  String historyTitleFeet(String time) {
    return 'ফুট স্কেল - $time';
  }

  @override
  String historyTitleGuniya(String time) {
    return 'গুনিয়া স্কেল - $time';
  }

  @override
  String historyTitleNol(String time) {
    return 'নল (৪ হাত) - $time';
  }

  @override
  String get timeMorning => 'সকাল';

  @override
  String get timeNoon => 'দুপুর';

  @override
  String get timeAfternoon => 'বিকাল';

  @override
  String get timeEvening => 'সন্ধ্যা';

  @override
  String get timeNight => 'রাত';

  @override
  String timeOfDay(String period, String time) {
    return '$period $time';
  }

  @override
  String dateMonthDay(String month, String day) {
    return '$month, $day';
  }

  @override
  String get month1 => 'জানুয়ারি';

  @override
  String get month2 => 'ফেব্রুয়ারি';

  @override
  String get month3 => 'মার্চ';

  @override
  String get month4 => 'এপ্রিল';

  @override
  String get month5 => 'মে';

  @override
  String get month6 => 'জুন';

  @override
  String get month7 => 'জুলাই';

  @override
  String get month8 => 'আগস্ট';

  @override
  String get month9 => 'সেপ্টেম্বর';

  @override
  String get month10 => 'অক্টোবর';

  @override
  String get month11 => 'নভেম্বর';

  @override
  String get month12 => 'ডিসেম্বর';

  @override
  String shotokAmount(String value) {
    return '$value শতক';
  }

  @override
  String get favoritesTitle => 'পছন্দের তালিকা';

  @override
  String get favoritesEmpty => 'কোনো পছন্দের পরিমাপ নেই';

  @override
  String get favoritesEmptyHint =>
      'ইতিহাস থেকে পছন্দের পরিমাপগুলো এখানে দেখতে পাবেন।';

  @override
  String get methodFeet => 'ফুট';

  @override
  String get methodGuniya => 'গুনিয়া';

  @override
  String get methodNol => 'নল (৪ হাত)';

  @override
  String get methodNolShort => 'নল';

  @override
  String get methodInputFeet => 'ফুট/ফিট এর মাপ';

  @override
  String get methodInputGuniya => 'গুনিয়া এর মাপ';

  @override
  String get methodInputNol => 'নল এর মাপ';

  @override
  String get methodHintFeet => 'উদাহরণঃ ৬২';

  @override
  String get methodHintGuniya => 'উদাহরণঃ ৩.২';

  @override
  String get methodHintNol => 'উদাহরণঃ ১০';

  @override
  String get fieldSemanticsFeet => 'ফুট/ফিট এর মাপ';

  @override
  String get fieldSemanticsGuniya => 'গুনিয়া স্কেলের মাপ';

  @override
  String get fieldSemanticsNol => 'নলের মাপ';

  @override
  String get measureFeet => 'ফুট';

  @override
  String get measureInch => 'ইঞ্চি';

  @override
  String get measureLink => 'লিংক';

  @override
  String get measureNol => 'নল';

  @override
  String get measureHat => 'হাত';

  @override
  String feetAndInch(String feet, String inches) {
    return '$feet ফুট $inches ইঞ্চি';
  }

  @override
  String unitNoteGuniya(String feet) {
    return '১ লিংক = $feet ফুট';
  }

  @override
  String unitNoteNol(String feet) {
    return '১ নল = $feet ফুট (৪ হাত)';
  }

  @override
  String get shapeRectangle => 'আয়তক্ষেত্র';

  @override
  String get shapeSquare => 'বর্গক্ষেত্র';

  @override
  String get shapeTriangle => 'ত্রিভুজ';

  @override
  String get shapeTrapezium => 'ট্রাপিজিয়াম';

  @override
  String get shapeCircle => 'বৃত্ত';

  @override
  String get shapePolygon => 'অনিয়মিত/বহুভুজ';

  @override
  String get fieldLength => 'দৈর্ঘ্য';

  @override
  String get fieldWidth => 'প্রস্থ';

  @override
  String get fieldSide => 'এক পাশ';

  @override
  String get fieldBase => 'ভূমি';

  @override
  String get fieldHeight => 'উচ্চতা';

  @override
  String get fieldSide1 => 'বাহু ১';

  @override
  String get fieldSide2 => 'বাহু ২';

  @override
  String get fieldSide3 => 'বাহু ৩';

  @override
  String get fieldParallel1 => 'প্রথম সমান্তরাল বাহু';

  @override
  String get fieldParallel2 => 'দ্বিতীয় সমান্তরাল বাহু';

  @override
  String get fieldRadius => 'ব্যাসার্ধ';

  @override
  String get fieldNorth => 'উত্তর আইল';

  @override
  String get fieldEast => 'পূর্ব আইল';

  @override
  String get fieldSouth => 'দক্ষিণ আইল';

  @override
  String get fieldWest => 'পশ্চিম আইল';

  @override
  String get fieldDiagonal => 'কর্ণ';

  @override
  String fieldTriangleSide(String number, String side) {
    return 'ত্রিভুজ $number — বাহু $side';
  }

  @override
  String fieldNumbered(String label, String number) {
    return '$label $number';
  }

  @override
  String errMissingField(String field) {
    return '$field-এর মাপ পাওয়া যায়নি।';
  }

  @override
  String errEnterField(String field) {
    return '$field-এর মাপ দিন।';
  }

  @override
  String get errEmptyInput => 'মাপের ঘর খালি রাখা যাবে না।';

  @override
  String get errTriangleSides =>
      'আইল ও কর্ণের মাপ দিয়ে বৈধ ত্রিভুজ তৈরি হচ্ছে না। মাপগুলো যাচাই করুন।';

  @override
  String get errAreaFailed =>
      'প্রদত্ত মাপ দিয়ে ক্ষেত্রফল নির্ণয় করা যাচ্ছে না।';

  @override
  String get errEnterLand => 'জমির মাপ দিন।';

  @override
  String get errEnterOnePart => 'কমপক্ষে একটি জমির অংশের মাপ দিন।';

  @override
  String get errInvalidArea => 'সঠিক জমির মাপ দিন।';

  @override
  String get errTriangleInvalid => 'ত্রিভুজের সঠিক মাপ দিন।';

  @override
  String get errRectangleMode =>
      'আয়তক্ষেত্রের জন্য সঠিক পরিমাপ পদ্ধতি নির্বাচন করুন।';

  @override
  String get errLengthWidth => 'সঠিক দৈর্ঘ্য ও প্রস্থের মাপ দিন।';

  @override
  String errAtLeastOne(String label) {
    return 'কমপক্ষে একটি $label দিন।';
  }

  @override
  String get errBoundaryArea =>
      'প্রদত্ত আইল ও কর্ণের মাপ দিয়ে বৈধ জমির ক্ষেত্রফল নির্ণয় করা যাচ্ছে না।';

  @override
  String get errPolygonSides =>
      'অনিয়মিত জমির প্রতিটি ত্রিভুজের ৩টি বাহুর মাপ দিন।';

  @override
  String errTrianglePrefix(String number, String message) {
    return 'ত্রিভুজ $number: $message';
  }

  @override
  String errInvalidNumberText(String text) {
    return 'সঠিক সংখ্যা লিখুন: $text';
  }

  @override
  String get errNegativeMeasure => 'ঋণাত্মক মাপ দেওয়া যাবে না।';

  @override
  String get errPolygonEmpty => 'অনিয়মিত জমির ত্রিভুজগুলোর বাহুর মাপ দিন।';

  @override
  String errPartEmpty(String number, String shape) {
    return 'অংশ $number-এর $shape এর মাপ দিন।';
  }

  @override
  String get errInputInvalid => 'ইনপুট সঠিক নয়।';

  @override
  String get errCalcFailed => 'হিসাব করার সময় সমস্যা হয়েছে।';

  @override
  String get calcTitle => 'জমির মাপ';

  @override
  String get calcMethodTitle => 'পরিমাপের মাধ্যম';

  @override
  String get calcAddPart => 'আরেকটি অংশ যোগ করুন';

  @override
  String get calcCalculate => 'হিসাব করুন';

  @override
  String get calcAddField => 'আরেকটি মাপের ঘর যোগ করুন';

  @override
  String get calcRemoveField => 'এই মাপের ঘরটি মুছুন';

  @override
  String get calcPickShape => 'জমির আকৃতি নির্বাচন করুন';

  @override
  String calcPartTitle(String number) {
    return 'জমির অংশ $number';
  }

  @override
  String get calcRemovePart => 'অংশ মুছে দিন';

  @override
  String get calcResetTooltip => 'সব মুছে নতুন করে শুরু করুন';

  @override
  String get calcPolygonHelp =>
      'অনিয়মিত জমিতে কর্ণ টেনে জমিকে ত্রিভুজে ভাগ করুন। প্রতিটি ত্রিভুজের ৩টি বাহুর মাপ দিন।';

  @override
  String get calcAddTriangle => 'আরেকটি ত্রিভুজ যোগ করুন';

  @override
  String calcRemoveTriangle(String number) {
    return 'ত্রিভুজ $number বাদ দিন';
  }

  @override
  String get modeLengthWidth => 'দৈর্ঘ্য × প্রস্থ';

  @override
  String get modeFourSides => '৪ বাহু + কর্ণ';

  @override
  String get modeCalcType => 'হিসাবের ধরন';

  @override
  String get modeBaseHeight => 'ভূমি + উচ্চতা';

  @override
  String get modeThreeSides => '৩ বাহু';

  @override
  String get resultTitle => 'হিসাবের ফলাফল';

  @override
  String resultMethod(String method) {
    return 'পরিমাপের মাধ্যম: $method';
  }

  @override
  String resultPart(String number, String shape) {
    return 'অংশ $number · $shape';
  }

  @override
  String squareFeetAmount(String value) {
    return '$value বর্গফুট';
  }

  @override
  String resultTriangle(String number, String value) {
    return 'ত্রিভুজ $number: $value বর্গফুট';
  }

  @override
  String get summaryTitle => 'ফলাফল';

  @override
  String get summaryTotalSquareFeet => 'মোট বর্গফুট';

  @override
  String get summaryBigha => 'বিঘা';

  @override
  String get summaryKatha => 'কাঠা';

  @override
  String get summaryShotok => 'শতক';

  @override
  String bighaAmount(String value) {
    return '$value বিঘা';
  }

  @override
  String kathaAmount(String value) {
    return '$value কাঠা';
  }

  @override
  String get summaryTotalLand => 'মোট জমি';

  @override
  String get plotLoadFailed => 'প্লট পড়া যায়নি।';

  @override
  String get plotDetailsTitle => 'প্লটের বিস্তারিত';

  @override
  String get plotUpdated => 'প্লটের তথ্য আপডেট হয়েছে।';

  @override
  String get plotSectionAdmin => 'প্রশাসনিক অবস্থান';

  @override
  String get plotSectionIdentity => 'প্লট পরিচিতি';

  @override
  String get plotSectionMeasurement => 'পরিমাপের তথ্য';

  @override
  String get plotListNoMatch => 'কিছু পাওয়া যায়নি';

  @override
  String get plotListEmpty => 'কোনো প্লট রেকর্ড নেই';

  @override
  String get plotListNoMatchHint =>
      'অন্য নম্বর বা নাম লিখুন, অথবা উপরের চিপ বদলে দেখুন।';

  @override
  String get plotListEmptyHint =>
      'দাগ নম্বর, মালিকের নাম ও জমির মাপ লিখে রাখলে পরে সহজেই খুঁজে পাবেন।';

  @override
  String plotDag(String number) {
    return 'দাগ নং $number';
  }

  @override
  String get plotComplete => 'সম্পূর্ণ';

  @override
  String get plotIncomplete => 'অসম্পূর্ণ';

  @override
  String plotKhatian(String number) {
    return 'খতিয়ান $number';
  }

  @override
  String get plotNoAddress => 'ঠিকানা দেওয়া হয়নি';

  @override
  String get plotNotGiven => 'দেওয়া হয়নি';

  @override
  String get timeJustNow => 'এইমাত্র';

  @override
  String timeMinutesAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString মিনিট আগে',
    );
    return '$_temp0';
  }

  @override
  String timeHoursAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString ঘণ্টা আগে',
    );
    return '$_temp0';
  }

  @override
  String timeDaysAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString দিন আগে',
    );
    return '$_temp0';
  }

  @override
  String mouzaLabel(String name) {
    return 'মৌজা $name';
  }

  @override
  String get infoDivision => 'বিভাগ';

  @override
  String get infoDistrict => 'জেলা';

  @override
  String get infoUpazila => 'উপজেলা';

  @override
  String get infoUnion => 'ইউনিয়ন';

  @override
  String get infoMouza => 'মৌজা / গ্রাম';

  @override
  String get infoJl => 'জে এল নাম্বার';

  @override
  String get infoDag => 'দাগ নাম্বার';

  @override
  String get infoKhatian => 'খতিয়ান নাম্বার';

  @override
  String get infoOwner => 'মালিকের নাম';

  @override
  String get plotResultMissing => 'হিসাবের ফলাফল পাওয়া যায়নি।';

  @override
  String get valSelectDivision => 'বিভাগ নির্বাচন করুন।';

  @override
  String get valSelectDistrict => 'জেলা নির্বাচন করুন।';

  @override
  String get valSelectUpazila => 'উপজেলা নির্বাচন করুন।';

  @override
  String get valSelectUnion => 'ইউনিয়ন নির্বাচন করুন।';

  @override
  String get valCalculateFirst => 'প্রথমে ক্যালকুলেটর দিয়ে জমির পরিমাপ করুন।';

  @override
  String get valMethodMissing => 'পরিমাপের মাধ্যম পাওয়া যায়নি।';

  @override
  String get plotSavedUpdated => 'প্লটের তথ্য সফলভাবে আপডেট করা হয়েছে।';

  @override
  String get plotSavedNew => 'প্লট সফলভাবে সংরক্ষণ করা হয়েছে।';

  @override
  String get plotUpdateFailed => 'প্লট আপডেট করা যায়নি।';

  @override
  String get plotSaveFailed => 'প্লট সংরক্ষণ করা যায়নি।';

  @override
  String get plotEditTitle => 'প্লট সম্পাদনা করুন';

  @override
  String get plotNewTitle => 'নতুন প্লট যোগ করুন';

  @override
  String get plotLocationLoadFailed => 'প্রশাসনিক তথ্য লোড করা যায়নি।';

  @override
  String get hintDag => 'দাগ নং *';

  @override
  String get hintKhatian => 'খতিয়ান';

  @override
  String get formMeasureTitle => 'জমির পরিমাপ';

  @override
  String get formAddViaCalculator => 'ক্যালকুলেটর দিয়ে যুক্ত করুন';

  @override
  String get formMeasureResult => 'পরিমাপের ফলাফল';

  @override
  String get formChange => 'পরিবর্তন';

  @override
  String formMethod(String method) {
    return 'পদ্ধতি: $method';
  }

  @override
  String get hintMouza => 'মৌজা / গ্রাম (লিখুন বা তালিকা থেকে বাছুন)';

  @override
  String get helperUnionFirst => 'আগে ইউনিয়ন বেছে নিন';

  @override
  String jlLabel(String number) {
    return 'জে.এল. $number';
  }

  @override
  String get hintJlNo => 'জে এল নং';

  @override
  String get saveChanges => 'পরিবর্তন সংরক্ষণ করুন';

  @override
  String get savePlot => 'প্লট সংরক্ষণ করুন';

  @override
  String get searchHintAll => 'দাগ, খতিয়ান, মৌজা বা মালিক';

  @override
  String get searchHintDag => 'দাগ নম্বর লিখুন';

  @override
  String get searchHintKhatian => 'খতিয়ান নম্বর লিখুন';

  @override
  String get searchHintJl => 'জে.এল. নম্বর লিখুন';

  @override
  String get searchHintMouza => 'মৌজার নাম লিখুন';

  @override
  String get searchHintOwner => 'মালিকের নাম লিখুন';

  @override
  String get scopeDag => 'দাগ';

  @override
  String get scopeKhatian => 'খতিয়ান';

  @override
  String get scopeJl => 'জে.এল.';

  @override
  String get scopeMouza => 'মৌজা';

  @override
  String get scopeOwner => 'মালিক';

  @override
  String get plotNoMeasurement => 'কোনো পরিমাপের তথ্য নেই';

  @override
  String plotMeasureMethod(String method) {
    return 'মাপের পদ্ধতি: $method';
  }

  @override
  String plotPartTitle(String number, String shape) {
    return 'অংশ $number • $shape';
  }

  @override
  String get plotLegacyTitle => 'মাপ';

  @override
  String triangleHeading(String number) {
    return 'ত্রিভুজ $number';
  }

  @override
  String get aboutTitle => 'অ্যাপ সম্পর্কে';

  @override
  String get aboutAppSummary =>
      'ডিজিটাল আমিন জমির মাপ থেকে ক্ষেত্রফল হিসাব করে, এক জমির একক অন্য এককে বদলে দেয় এবং আপনার প্লটের তথ্য ফোনে জমা রাখে।';

  @override
  String get aboutNoticeTitle => 'গুরুত্বপূর্ণ সতর্কতা';

  @override
  String get aboutNoticeBody =>
      'এই অ্যাপের হিসাব শুধু আনুমানিক ধারণার জন্য। সরকারি ভূমি অফিসের রেকর্ডই চূড়ান্ত। জমি কেনাবেচা, দলিল বা মামলার আগে ভূমি অফিস বা অভিজ্ঞ আমিনের সাথে মিলিয়ে নিন।';

  @override
  String get aboutRulesTitle => 'হিসাবের নিয়ম';

  @override
  String get aboutRulesBody =>
      'ক্ষেত্রফল ও এককের মান বাংলাদেশ সরকারের ভূমি মন্ত্রণালয়ের (minland.gov.bd) প্রকাশিত নিয়ম অনুযায়ী ধরা হয়েছে। ত্রিভুজের তিন বাহু দেওয়া থাকলে হেরনের সূত্রে ক্ষেত্রফল বের হয়।';

  @override
  String get aboutVariantsTitle => 'বিঘা ও কানির মান';

  @override
  String get aboutVariantsBody =>
      'এলাকাভেদে বিঘা ও কানির মান আলাদা হয়। সেটিংসে আপনার এলাকার মান বেছে নিন, হিসাব সেই মানে হবে।';

  @override
  String get aboutPrivacyTitle => 'আপনার তথ্য';

  @override
  String get aboutPrivacyBody =>
      'প্লট, ইতিহাস ও পছন্দ শুধু আপনার ফোনে জমা থাকে। অ্যাপ ইন্টারনেটে কিছু পাঠায় না, আর কোনো অ্যাকাউন্টও লাগে না।';

  @override
  String get shareButton => 'শেয়ার করুন';

  @override
  String get shareFailed => 'শেয়ার করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get shareDisclaimer =>
      'আনুমানিক হিসাব। সরকারি ভূমি অফিসের রেকর্ডই চূড়ান্ত।';

  @override
  String get backupTitle => 'ব্যাকআপ ও রিস্টোর';

  @override
  String get backupIntro =>
      'আপনার সব প্লট ও হিসাবের ইতিহাস একটি ফাইলে রেখে দিন। ফোন বদলালে বা অ্যাপ মুছে ফেললে ওই ফাইল থেকে সব ফিরিয়ে আনতে পারবেন।';

  @override
  String backupCounts(String plots, String history) {
    return 'এই ফোনে $plots টি প্লট ও $history টি হিসাব আছে।';
  }

  @override
  String get backupCreateTitle => 'ব্যাকআপ ফাইল বানান';

  @override
  String get backupCreateHint =>
      'ফাইলটা হোয়াটসঅ্যাপ, ইমেইল বা গুগল ড্রাইভে পাঠিয়ে নিরাপদে রাখুন।';

  @override
  String get backupCreateButton => 'ব্যাকআপ বানিয়ে পাঠান';

  @override
  String get backupRestoreTitle => 'ব্যাকআপ থেকে ফিরিয়ে আনুন';

  @override
  String get backupRestoreHint =>
      'ব্যাকআপ ফাইল বেছে নিন। এখনকার কিছু মুছবে না। ফাইলের তথ্য যোগ হবে, আর একই প্লট বা হিসাব থাকলে ফাইলের তথ্যটাই বসবে।';

  @override
  String get backupRestoreButton => 'ফাইল বেছে ফিরিয়ে আনুন';

  @override
  String get backupBusy => 'অপেক্ষা করুন…';

  @override
  String get backupShareText => 'ডিজিটাল আমিন ব্যাকআপ';

  @override
  String backupCreated(String plots, String history) {
    return 'ব্যাকআপ ফাইল তৈরি হয়েছে ($plots টি প্লট, $history টি হিসাব)। ফাইলটা নিরাপদ জায়গায় রাখুন।';
  }

  @override
  String get backupEmpty =>
      'ব্যাকআপ করার মতো কিছু নেই। আগে একটি প্লট বা হিসাব সেভ করুন।';

  @override
  String get backupFailed => 'ব্যাকআপ বানানো যায়নি। আবার চেষ্টা করুন।';

  @override
  String restoreDone(String plots, String history) {
    return 'ফিরিয়ে আনা হয়েছে: $plots টি প্লট ও $history টি হিসাব।';
  }

  @override
  String restoreSkipped(String count) {
    return '$count টি রেকর্ড পড়া যায়নি, তাই বাদ দেওয়া হয়েছে।';
  }

  @override
  String get restoreNothing => 'ফাইলে কোনো প্লট বা হিসাব নেই।';

  @override
  String get restoreNotBackup => 'এটা ডিজিটাল আমিনের ব্যাকআপ ফাইল নয়।';

  @override
  String get restoreTooNew =>
      'ফাইলটা অ্যাপের নতুন সংস্করণের। আগে অ্যাপ আপডেট করুন।';

  @override
  String get restoreCorrupt =>
      'ফাইলটা নষ্ট বা অসম্পূর্ণ। কিছুই ফিরিয়ে আনা হয়নি।';

  @override
  String get restoreFailed => 'ফিরিয়ে আনা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get plotDelete => 'প্লট মুছুন';

  @override
  String get plotDeleted => 'প্লট মুছে ফেলা হয়েছে।';

  @override
  String get plotUndo => 'ফিরিয়ে আনুন';

  @override
  String get plotDeleteFailed => 'প্লট মোছা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get backupTextTitle => 'লেখা কপি-পেস্ট করে';

  @override
  String get backupTextHint =>
      'ফাইল বাছতে সমস্যা হলে এটা ব্যবহার করুন। ব্যাকআপের লেখা কপি করে হোয়াটসঅ্যাপ বা নোটে নিজেকে পাঠিয়ে রাখুন। দরকারের সময় সেই লেখা কপি করে এখানে ফিরিয়ে আনুন।';

  @override
  String get backupCopyButton => 'ব্যাকআপের লেখা কপি করুন';

  @override
  String get backupPasteButton => 'কপি করা লেখা থেকে ফিরিয়ে আনুন';

  @override
  String backupCopied(String plots, String history) {
    return 'ব্যাকআপের লেখা কপি হয়েছে ($plots টি প্লট, $history টি হিসাব)। এবার হোয়াটসঅ্যাপ বা নোটে পেস্ট করে রাখুন।';
  }

  @override
  String get restoreClipboardEmpty =>
      'কপি করা কোনো লেখা পাওয়া যায়নি। আগে ব্যাকআপের লেখা কপি করুন।';

  @override
  String get incomingBackupTitle => 'ব্যাকআপ ফাইল পাওয়া গেছে';

  @override
  String incomingBackupBody(String plots, String history) {
    return 'এই ফাইলে $plots টি প্লট ও $history টি হিসাব আছে। ফিরিয়ে আনবেন? এখনকার কিছু মুছবে না।';
  }

  @override
  String get incomingBackupYes => 'ফিরিয়ে আনুন';

  @override
  String get incomingBackupNo => 'এখন না';

  @override
  String get backupMenu => 'ব্যাকআপ';

  @override
  String get restoreMenu => 'রিস্টোর';

  @override
  String get backupChooseTitle => 'কোথায় ব্যাকআপ রাখবেন?';

  @override
  String get backupToDevice => 'ফোনের ডাউনলোড ফোল্ডারে সেভ করুন';

  @override
  String get backupToShare => 'হোয়াটসঅ্যাপ, ইমেইল বা ড্রাইভে পাঠান';

  @override
  String backupSavedToDevice(String path, String plots, String history) {
    return 'ব্যাকআপ সেভ হয়েছে: $path ($plots টি প্লট, $history টি হিসাব)।';
  }

  @override
  String get plotDeleteConfirmTitle => 'প্লটটি মুছবেন?';

  @override
  String get plotDeleteConfirmBody =>
      'এই প্লটের সব তথ্য মুছে যাবে। ভুল হলে মোছার পরে কয়েক সেকেন্ডের মধ্যে \"ফিরিয়ে আনুন\" চাপতে পারবেন।';

  @override
  String get plotDeleteYes => 'হ্যাঁ, মুছুন';

  @override
  String get plotDeleteNo => 'না, থাক';

  @override
  String get calcModeNormal => 'সাধারণ হিসাব';

  @override
  String get calcModeFill => 'মোট জমি থেকে মাপ';

  @override
  String get calcTargetTitle => 'মোট জমির পরিমাণ';

  @override
  String get calcTargetHelp =>
      'মোট জমি লিখুন, তারপর নিচে যেকোনো এক পাশের মাপ দিন। বাকি মাপ নিজে বের হয়ে ঘরে বসবে। চাইলে সেই ঘরের মাপ নিজে বদলাতে পারবেন।';

  @override
  String get calcTargetShapes =>
      'আয়তক্ষেত্র, বর্গ, বৃত্ত, ত্রিভুজ (ভূমি ও উচ্চতা) আর ট্রাপিজিয়ামে কাজ করে।';

  @override
  String get historyDetailsTitle => 'হিসাবের বিস্তারিত';

  @override
  String get historyDelete => 'হিসাব মুছুন';

  @override
  String get historyDeleteConfirmTitle => 'হিসাবটি মুছবেন?';

  @override
  String get historyDeleteConfirmBody =>
      'এই হিসাব ইতিহাস থেকে মুছে যাবে। এর সাথে যুক্ত প্লট থাকলে সেটা মুছবে না। ভুল হলে মোছার পরে কয়েক সেকেন্ডের মধ্যে \"ফিরিয়ে আনুন\" চাপতে পারবেন।';

  @override
  String get historyDeleted => 'হিসাব মুছে ফেলা হয়েছে।';

  @override
  String get historyDeleteFailed => 'হিসাব মোছা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get onboardingTitle1 => 'মাপ দিয়ে জমির পরিমাণ জানুন';

  @override
  String get onboardingBody1 =>
      'দৈর্ঘ্য আর প্রস্থ লিখলেই বিঘা, কাঠা, শতক ও বর্গফুটে জমির পরিমাণ পাবেন। ফুট, গুনিয়া বা নল, যে পদ্ধতিতে মাপেন সেটাই বেছে নিন।';

  @override
  String get onboardingTitle2 => 'মোট জমি জানা থাকলে বাকি মাপ অ্যাপ বলে দেবে';

  @override
  String get onboardingBody2 =>
      'যেমন জমি ৫ শতক, দৈর্ঘ্য ৬৮ ফুট, কিন্তু প্রস্থ জানা নেই। হিসাব পাতার উপরে \"মোট জমি থেকে মাপ\" বেছে মোট জমি ও এক পাশের মাপ লিখুন। প্রস্থ অ্যাপ বের করে দেবে।';

  @override
  String get onboardingTitle3 => 'প্লটের হিসাব সেভ করে রাখুন';

  @override
  String get onboardingBody3 =>
      'দাগ নম্বর, মালিকের নাম ও মাপসহ প্লট সেভ করুন। পরে সব প্লট এক জায়গায় খুঁজে পাবেন, আর হিসাব বন্ধুদের হোয়াটসঅ্যাপে পাঠাতে পারবেন।';

  @override
  String get onboardingTitle4 => 'ব্যাকআপ রাখুন, তথ্য হারাবে না';

  @override
  String get onboardingBody4 =>
      'ফোন বদলালে বা অ্যাপ মুছলে তথ্য চলে যায়। \"আরও\" পাতা থেকে ব্যাকআপ করে ফোনের ডাউনলোড ফোল্ডারে, হোয়াটসঅ্যাপে বা ইমেইলে রেখে দিন।';

  @override
  String get onboardingSkip => 'বাদ দিন';

  @override
  String get onboardingNext => 'পরের ধাপ';

  @override
  String get onboardingBack => 'আগের ধাপ';

  @override
  String get onboardingStart => 'শুরু করুন';

  @override
  String get onboardingDone => 'বুঝেছি';

  @override
  String get onboardingMenu => 'ব্যবহারের নিয়ম';

  @override
  String onboardingPageOf(String current, String total) {
    return 'ধাপ $current / $total';
  }

  @override
  String get historyEmptyHint =>
      'হিসাব পাতায় জমির মাপ দিয়ে হিসাব করলে ফলাফল এখানে জমা হবে।';

  @override
  String get plotAddFirst => 'প্রথম প্লট যুক্ত করুন';

  @override
  String get calcTargetHelpShow => 'নির্দেশনা দেখুন';

  @override
  String get calcTargetHelpHide => 'নির্দেশনা লুকান';

  @override
  String calcFillTooLarge(String max, String unit, String target, String diff) {
    return 'এই বাহুগুলো দিয়ে সর্বোচ্চ $max $unit হয়, কিন্তু এই অংশের জমি $target $unit (পার্থক্য প্রায় $diff বর্গফুট)। সবচেয়ে কাছের কর্ণ বসানো হয়েছে। কর্ণের ঘরটি অ্যাপ নিজে ভরেছে, ওটা নিজে বদলাবেন না। কোনো বাহুর মাপ একটু বাড়ান অথবা জমি কমান।';
  }

  @override
  String get calcFillNoFit =>
      'এই মাপগুলো দিয়ে মোট জমির সাথে মেলানো যাচ্ছে না। মাপ বা মোট জমি আরেকবার দেখে নিন।';

  @override
  String calcFillTooSmall(String min, String unit) {
    return 'এই বাহুগুলো দিয়ে কমপক্ষে $min $unit জমি হয়, কিন্তু মোট জমি তার চেয়ে কম। কোনো বাহুর মাপ একটু কমান অথবা মোট জমি বাড়ান।';
  }

  @override
  String calcFillSkewed(String max, String unit, String target, String diff) {
    return 'এই বাহুগুলো দিয়ে সর্বোচ্চ $max $unit হতে পারে, কিন্তু এই অংশের জমি $target $unit (পার্থক্য প্রায় $diff বর্গফুট)। কর্ণ বসানো হয়েছে, তাই আকার একটু বাঁকা ধরা হয়েছে। কর্ণের ঘরটি অ্যাপ নিজে ভরেছে, ওটা নিজে বদলাবেন না। বাহুর মাপ আরেকবার দেখে নিন।';
  }

  @override
  String get errorScreenTitle => 'কিছু একটা সমস্যা হয়েছে';

  @override
  String get errorScreenHint =>
      'এই অংশটি দেখানো যায়নি। আগের পাতায় ফিরে আবার চেষ্টা করুন। আপনার সংরক্ষিত তথ্য মুছে যায়নি।';

  @override
  String get plotDagMissing => 'দাগ নম্বর নেই';

  @override
  String get valDag => 'দাগ নম্বর অবশ্যই দিতে হবে।';

  @override
  String get aminProfileMenu => 'আমিনের তথ্য';

  @override
  String get aminProfileTitle => 'আমিনের তথ্য';

  @override
  String get aminProfileHint =>
      'এই তথ্য রিপোর্টে \"প্রস্তুতকারক\" হিসেবে ছাপা হবে। * চিহ্নিত ঘরগুলো লিখতে হবে, বাকিগুলো ইচ্ছামতো।';

  @override
  String get aminName => 'আমিনের নাম';

  @override
  String get aminFatherName => 'পিতার নাম';

  @override
  String get aminMobile => 'মোবাইল নম্বর';

  @override
  String get aminOffice => 'অফিস বা প্রতিষ্ঠানের নাম';

  @override
  String get aminAddress => 'ঠিকানা';

  @override
  String get aminLicenseNumber => 'লাইসেন্স / নিবন্ধন নম্বর';

  @override
  String get aminLicenseAuthority => 'লাইসেন্স প্রদানকারী কর্তৃপক্ষ';

  @override
  String get aminNameRequired => 'নাম লিখুন।';

  @override
  String get aminMobileInvalid =>
      'মোবাইল নম্বর ১১ অঙ্কের হতে হবে (যেমন ০১৭১২৩৪৫৬৭৮)।';

  @override
  String get aminSaved => 'আমিনের তথ্য সংরক্ষণ হয়েছে।';

  @override
  String get reportTitle => 'জমির তথ্য প্রতিবেদন';

  @override
  String get reportPreparedBy => 'প্রস্তুতকারক (আমিন)';

  @override
  String reportGeneratedOn(String date) {
    return 'তৈরির তারিখ: $date';
  }

  @override
  String plotPdfShareText(String dag) {
    return 'দাগ নং $dag-এর জমির প্রতিবেদন (ডিজিটাল আমিন)';
  }

  @override
  String get plotPdfFailed => 'PDF বানানো যায়নি। আবার চেষ্টা করুন।';

  @override
  String get aminMissingTitle => 'আমিনের তথ্য দেওয়া নেই';

  @override
  String get aminMissingBody =>
      'রিপোর্টে আপনার নাম ও লাইসেন্সের তথ্য ছাপতে আগে \"আমিনের তথ্য\" পুরো লিখে নিন।';

  @override
  String get aminMissingFill => 'তথ্য দিন';

  @override
  String get aminMissingSkip => 'তথ্য ছাড়াই শেয়ার';

  @override
  String get aminFatherRequired => 'পিতার নাম লিখুন।';

  @override
  String get aminMobileRequired => 'মোবাইল নম্বর লিখুন।';

  @override
  String get aminAddressRequired => 'ঠিকানা লিখুন।';

  @override
  String get aminLicenseRequired => 'লাইসেন্স বা নিবন্ধন নম্বর লিখুন।';

  @override
  String get plotShareChooseTitle => 'কীভাবে শেয়ার করবেন?';

  @override
  String get plotShareAsPdf => 'PDF ফাইল হিসেবে';

  @override
  String get plotShareAsText => 'লেখা (টেক্সট) হিসেবে';

  @override
  String reportDate(String date) {
    return 'তারিখ: $date';
  }

  @override
  String get reportAmount => 'জমির পরিমাণ';

  @override
  String get reportAppIntro =>
      'ডিজিটাল আমিন — বাংলাদেশের জমির মাপ, হিসাব ও প্লট রেকর্ডের ডিজিটাল সহায়ক';

  @override
  String get converterModeConvert => 'একক রূপান্তর';

  @override
  String get landPriceTab => 'জমির মূল্য';

  @override
  String get landPriceSavedList => 'সেভ করা মূল্য';

  @override
  String get landPriceHowMuchTitle => 'জমির দাম কত?';

  @override
  String get landPriceAmountLabel => 'দাম (টাকা)';

  @override
  String get landPricePerUnitTitle => 'এই দাম কোন এককের?';

  @override
  String landPricePerUnitChip(String unit) {
    return 'প্রতি $unit';
  }

  @override
  String get landPriceQuantityTitle => 'কতটুকু জমির মূল্য জানতে চান?';

  @override
  String get landPriceQuantityLabel => 'জমির পরিমাণ';

  @override
  String get landPriceTotalTitle => 'মোট মূল্য';

  @override
  String landPriceTaka(String amount) {
    return '$amount টাকা';
  }

  @override
  String landPricePerShotok(String amount) {
    return 'প্রতি শতকের দাম: $amount টাকা';
  }

  @override
  String get landPriceHint =>
      'দাম ও জমির পরিমাণ লিখলে মোট মূল্য এখানে দেখা যাবে।';

  @override
  String get landPriceSave => 'ইতিহাসে সেভ করুন';

  @override
  String get landPriceSavedDone => 'সেভ হয়েছে';

  @override
  String get landPriceSavedMessage => 'মূল্যের হিসাব সেভ হয়েছে।';

  @override
  String get landPriceHistoryEmpty => 'এখনো কোনো মূল্য সেভ করা হয়নি';

  @override
  String get landPriceHistoryEmptyHint =>
      'হিসাব করে \"ইতিহাসে সেভ করুন\" চাপুন।';

  @override
  String landPriceRecordAmount(String amount, String unit) {
    return 'জমি: $amount $unit';
  }

  @override
  String landPriceRecordRate(String price, String unit) {
    return 'দাম: $price টাকা প্রতি $unit';
  }

  @override
  String get landPriceDelete => 'মুছুন';

  @override
  String get landPriceDeleted => 'হিসাব মুছে ফেলা হয়েছে।';

  @override
  String get landPriceUndo => 'ফিরিয়ে আনুন';

  @override
  String landPricePerKatha(String amount) {
    return 'প্রতি কাঠার দাম: $amount টাকা';
  }

  @override
  String get guideTitle => 'হিসাব কীভাবে হয়';

  @override
  String get guideIntro =>
      'খাতায় অঙ্ক কষার মতো ধাপে ধাপে দেখুন অ্যাপ কীভাবে হিসাব করে। নিজের সংখ্যা লিখে আপনার হাতের হিসাবের সঙ্গে মিলিয়ে নিন।';

  @override
  String get guideRoundNote =>
      'প্রতিটি ধাপে পুরো মান ধরে হিসাব হয়; এখানে লেখার সময় ৩ দশমিক পর্যন্ত দেখানো হয়।';

  @override
  String get guideSectionLength => 'মাপের একক';

  @override
  String get guideSectionShape => 'আকৃতি';

  @override
  String get guideEnterNumbers => 'সংখ্যা লিখলে এখানে হিসাব কষে দেখানো হবে।';

  @override
  String guideStepTitle(String n, String title) {
    return 'ধাপ $n: $title';
  }

  @override
  String get guideAnswer => 'উত্তর';

  @override
  String get guideAmount => 'পরিমাণ';

  @override
  String get guideFromUnit => 'যে এককে আছে';

  @override
  String get guideToUnit => 'যে এককে চাই';

  @override
  String get guideConvStep1 => 'প্রথমে বর্গফুটে নিই';

  @override
  String guideConvStep2(String unit) {
    return 'এবার $unit-এ নিই';
  }

  @override
  String get guideAlreadySqft =>
      'মাপ আগে থেকেই বর্গফুটে আছে, তাই এখানে কিছু করার নেই।';

  @override
  String guideNoteSplit(
    String unit,
    String parent,
    String n,
    String parentSqft,
    String sqft,
  ) {
    return '1 $unit = 1 $parent ÷ $n = $parentSqft ÷ $n = $sqft';
  }

  @override
  String guideNoteSquare(String unit, String side, String sqft) {
    return '1 $unit = $side ফুট × $side ফুট = $sqft';
  }

  @override
  String guideNoteBigha(String sqNol, String total) {
    return '1 বিঘা = 20 নল × 20 নল = 400 বর্গ নল; 1 বর্গ নল = $sqNol; 400 × $sqNol = $total';
  }

  @override
  String guideNoteBighaShotok(String shotok, String total) {
    return '1 বিঘা = 33 শতক; 33 × $shotok = $total';
  }

  @override
  String guideNoteKani(String sqNol, String total) {
    return '1 কানি = 120 বর্গ নল (8 হাতের নল); 1 বর্গ নল = $sqNol; 120 × $sqNol = $total';
  }

  @override
  String guideNoteKaniShotok(String shotok, String total) {
    return '1 কানি = 40 শতক; 40 × $shotok = $total';
  }

  @override
  String get guideLenStep1 => 'প্রতিটি মাপকে ফুটে নিই';

  @override
  String get guideLenStep2 => 'সব যোগ করি';

  @override
  String get guideLenStep3 => 'ফুট ও ইঞ্চিতে লিখলে';

  @override
  String get guideShapeStep1 => 'সূত্র';

  @override
  String get guideShapeStep2 => 'সংখ্যা বসাই';

  @override
  String get guideShapeStep3 => 'বড় এককে নিই';

  @override
  String get guideShapeFeetNote => 'সব মাপ ফুটে লিখুন।';

  @override
  String get guideFormulaRectangle => 'ক্ষেত্রফল = দৈর্ঘ্য × প্রস্থ';

  @override
  String get guideFormulaSquare => 'ক্ষেত্রফল = বাহু × বাহু';

  @override
  String get guideFormulaTriangle =>
      'হেরনের সূত্র: s = (a + b + c) ÷ 2; ক্ষেত্রফল = √( s × (s − a) × (s − b) × (s − c) )';

  @override
  String get guideFormulaTrapezium =>
      'ক্ষেত্রফল = (সমান্তরাল বাহু ১ + সমান্তরাল বাহু ২) × উচ্চতা ÷ 2';

  @override
  String get guideFormulaCircle =>
      'ক্ষেত্রফল = π × ব্যাসার্ধ × ব্যাসার্ধ (π = 3.14159265)';

  @override
  String get guidePriceStep1 => 'দাম প্রতি বর্গফুটে কত';

  @override
  String get guidePriceStep2 => 'জমি বর্গফুটে কত';

  @override
  String get guidePriceStep3 => 'মোট মূল্য';

  @override
  String get guidePriceStep4 => 'তুলনার জন্য';

  @override
  String get plotSectionBoundaries => 'চৌহদ্দি';

  @override
  String get boundaryNorth => 'উত্তর';

  @override
  String get boundarySouth => 'দক্ষিণ';

  @override
  String get boundaryEast => 'পূর্ব';

  @override
  String get boundaryWest => 'পশ্চিম';

  @override
  String get boundaryHelp =>
      'ঐচ্ছিক। দলিলে যেমন লেখা হয়: রাস্তা, পুকুর, করিম মিয়ার জমি ইত্যাদি।';

  @override
  String hintBoundary(String direction) {
    return '$direction দিকে কী আছে';
  }

  @override
  String get partitionTitle => 'জমির বাটোয়ারা';

  @override
  String get partitionIntro =>
      'মোট জমি আর প্রত্যেকের ভাগ লিখুন। কার কত পড়ল, বাকি কত থাকল ও ভাগ মিলল কি না দেখাবে। প্রস্থ দিলে কত ফুট লম্বায় পিলার বসবে তাও বলবে।';

  @override
  String get partitionTotalTitle => 'মোট জমি';

  @override
  String get partitionTotalLabel => 'মোট জমির পরিমাণ';

  @override
  String get partitionSharesTitle => 'প্রত্যেকের ভাগ';

  @override
  String partitionShareTitle(String n) {
    return 'অংশ $n';
  }

  @override
  String get partitionShareLabel => 'এই অংশের পরিমাণ';

  @override
  String get partitionAddShare => 'আরেকজন যোগ করুন';

  @override
  String get partitionRemoveShare => 'এই অংশ বাদ দিন';

  @override
  String get partitionResultTitle => 'ফল';

  @override
  String get partitionEnterTotal => 'মোট জমির পরিমাণ লিখুন।';

  @override
  String get partitionEnterShare => 'কমপক্ষে একজনের ভাগ লিখুন।';

  @override
  String get partitionBalanced => 'ভাগ ঠিক মিলেছে ✓';

  @override
  String partitionRemaining(String amount) {
    return 'বাকি জমি: $amount';
  }

  @override
  String partitionOver(String amount) {
    return 'ভাগ মোট জমির চেয়ে $amount বেশি হয়ে গেছে (!)';
  }

  @override
  String partitionSummaryTotal(String amount) {
    return 'মোট জমি: $amount';
  }

  @override
  String partitionSummaryGiven(String amount) {
    return 'ভাগকৃত জমি: $amount';
  }

  @override
  String get partitionDisclaimer =>
      'এটা শুধু অঙ্কের হিসাব। আইনি হিস্যা আদালত বা আইনজীবী ঠিক করেন।';

  @override
  String get partitionFixedTitle => 'কোন পাশ ঠিক রাখবেন? (ঐচ্ছিক)';

  @override
  String get partitionFixedHelp =>
      'যে পাশের মাপ ঠিক রাখতে চান সেটি বাছুন ও ফুটে লিখুন। অ্যাপ দেখাবে অন্য পাশে কত ফুট কাটতে হবে ও পিলার কোথায় বসবে।';

  @override
  String get partitionSideWidth => 'প্রস্থ ঠিক থাকবে';

  @override
  String get partitionSideLength => 'দৈর্ঘ্য ঠিক থাকবে';

  @override
  String get partitionFixedLabelWidth => 'প্রস্থ (ফুট)';

  @override
  String get partitionFixedLabelLength => 'দৈর্ঘ্য (ফুট)';

  @override
  String partitionDiagramLabel(String fixed, String cut) {
    return 'ছবি: $fixed থাকে, $cut দিকে কেটে ভাগ হয়';
  }

  @override
  String partitionCutDirection(String cut) {
    return '$cut দিকে কেটে ভাগ হয়';
  }

  @override
  String get partitionWordWidth => 'প্রস্থ';

  @override
  String get partitionWordLength => 'দৈর্ঘ্য';

  @override
  String partitionFeet(String feet) {
    return '$feet ফুট';
  }

  @override
  String partitionFixedValue(String side, String feet) {
    return '$side $feet ফুট (ঠিক থাকবে)';
  }

  @override
  String get partitionPillarNote => 'পিলার থেকে পিলারের দূরত্ব (ফুট)';

  @override
  String get partitionRemainingTitle => 'বাকি';

  @override
  String backupExtraPrices(String count) {
    return 'সেভ করা মূল্যের হিসাব: $countটি।';
  }

  @override
  String get backupExtraProfile => 'আমিন প্রোফাইলও আছে।';

  @override
  String restorePrices(String count) {
    return 'মূল্যের হিসাব ফিরেছে: $countটি।';
  }

  @override
  String get restoreProfile => 'আমিন প্রোফাইল ফিরেছে।';

  @override
  String get reportCalcTitle => 'জমির মাপের হিসাব';

  @override
  String get reportMethodLabel => 'পদ্ধতি';

  @override
  String get reportInfoDate => 'তারিখ';

  @override
  String get reportCalcInfo => 'হিসাবের তথ্য';

  @override
  String get reportArea => 'ক্ষেত্রফল';

  @override
  String get reportCalcShareText => 'জমির মাপের হিসাব (Digital Amin)';

  @override
  String get reportPartitionShareText => 'জমির বাটোয়ারা (Digital Amin)';

  @override
  String get partitionSaved => 'বাটোয়ারা সেভ হয়েছে';

  @override
  String get partitionSavedList => 'সেভ করা বাটোয়ারা';

  @override
  String get partitionHistoryEmpty => 'এখনো কোনো বাটোয়ারা সেভ করা হয়নি';

  @override
  String get partitionHistoryEmptyHint =>
      'বাটোয়ারার পাতায় হিসাব করে \"সেভ করুন\" চাপুন।';

  @override
  String partitionRecordTitle(String count) {
    return '$count জনের ভাগ';
  }

  @override
  String partitionRecordTotal(String amount) {
    return 'মোট জমি: $amount';
  }

  @override
  String get partitionDelete => 'এই বাটোয়ারা মুছুন';

  @override
  String get partitionDeleted => 'বাটোয়ারা মোছা হয়েছে';

  @override
  String get partitionOverTitle => 'বেশি';

  @override
  String partitionReportSize(
    String side,
    String feet,
    String start,
    String end,
  ) {
    return '$side $feet ফুট: পিলার বসবে $start ফুটে এবং $end ফুটে';
  }

  @override
  String get partitionSaveFailed => 'বাটোয়ারা সেভ করা যায়নি।';

  @override
  String get partitionShapeTitle => 'জমির আকার ও মাপ';

  @override
  String get partitionShapeRectangle => 'আয়তক্ষেত্র';

  @override
  String get partitionShapeTrapezoid => 'ট্রাপিজিয়াম';

  @override
  String get partitionShapeTriangle => 'ত্রিভুজ';

  @override
  String get partitionShapeHelpTrapezoid =>
      'যে দুই বাহু মুখোমুখি, পাশাপাশি চলেছে কিন্তু কখনো মিলবে না, সেই দুই বাহুর মাপ দিন। প্রত্যেকের ভাগ দুই বাহুতেই একই অনুপাতে কাটা হবে।';

  @override
  String get partitionShapeHelpTriangle =>
      'যে বাহুর ওপর ভাগগুলো পাশাপাশি বসবে সেই বাহুর (ভূমি) মাপ দিন। ভূমির প্রতিটি ভাগ থেকে বিপরীত কোণ পর্যন্ত রেখা টানা হবে।';

  @override
  String get partitionSideFirstLabel => '১ম সমান্তরাল বাহুর মাপ (ফুট)';

  @override
  String get partitionSideSecondLabel => '২য় সমান্তরাল বাহুর মাপ (ফুট)';

  @override
  String get partitionBaseLabel => 'ভূমির মাপ (ফুট)';

  @override
  String get partitionTaperSideFirst => '১ম বাহু';

  @override
  String get partitionTaperSideSecond => '২য় বাহু';

  @override
  String get partitionTaperBase => 'ভূমি';

  @override
  String partitionTaperLine(
    String side,
    String length,
    String start,
    String end,
  ) {
    return '$side $length ফুট: পিলার $start–$end';
  }

  @override
  String get partitionGivenTitle => 'ভাগকৃত জমি';

  @override
  String partitionPartners(String count) {
    return 'অংশীদার: $count জন';
  }

  @override
  String get partitionShapeQuadrilateral => 'চতুর্ভুজ';

  @override
  String get partitionShapeHelpQuad =>
      'চার বাহু আর ক–গ কর্ণের মাপ ফুটে লিখুন। কর্ণ মানে ক কোণ থেকে গ কোণ পর্যন্ত সোজা দূরত্ব। ভাগ ক–ঘ দিক থেকে খ–গ দিকে কাটা হবে।';

  @override
  String get partitionQuadLabelAB => 'ক–খ বাহু (ফুট)';

  @override
  String get partitionQuadLabelBC => 'খ–গ বাহু (ফুট)';

  @override
  String get partitionQuadLabelCD => 'গ–ঘ বাহু (ফুট)';

  @override
  String get partitionQuadLabelDA => 'ঘ–ক বাহু (ফুট)';

  @override
  String get partitionQuadLabelDiagonal => 'ক–গ কর্ণ (ফুট)';

  @override
  String get partitionQuadInvalid =>
      'এই মাপে চতুর্ভুজ হয় না। মাপগুলো আবার দেখুন, বিশেষ করে কর্ণ।';

  @override
  String get partitionQuadDiagramLabel =>
      'চতুর্ভুজের ছবি: কোণ ক, খ, গ, ঘ এবং ক থেকে গ কর্ণ';

  @override
  String get partitionCornerA => 'ক';

  @override
  String get partitionCornerB => 'খ';

  @override
  String get partitionCornerC => 'গ';

  @override
  String get partitionCornerD => 'ঘ';

  @override
  String get partitionQuadSideFirst => 'ক–খ বাহু';

  @override
  String get partitionQuadSideSecond => 'গ–ঘ বাহু';

  @override
  String partitionTaperCutLine(String length) {
    return 'ভাগের শেষে কাটার রেখা $length ফুট';
  }

  @override
  String partitionAreaOnly(String area) {
    return 'মাপ থেকে জমি: $area। মোট জমি লিখলে মিল দেখাবে।';
  }

  @override
  String partitionAreaMatch(String area) {
    return 'মাপ থেকে জমি: $area। মোট জমির সঙ্গে মিলেছে।';
  }

  @override
  String partitionAreaLess(String area, String diff) {
    return 'মাপ থেকে জমি: $area। মোট জমির চেয়ে $diff কম। বাহুর মাপ বাড়ান বা মোট জমি দেখুন।';
  }

  @override
  String partitionAreaMore(String area, String diff) {
    return 'মাপ থেকে জমি: $area। মোট জমির চেয়ে $diff বেশি। বাহুর মাপ কমান বা মোট জমি দেখুন।';
  }

  @override
  String get partitionQuadSideThird => 'খ–গ বাহু';

  @override
  String get partitionQuadSideFourth => 'ঘ–ক বাহু';

  @override
  String get partitionQuadStartTitle =>
      'সবার জমি কোন বাহু ছুঁয়ে থাকবে? (যেদিকে রাস্তা)';

  @override
  String get partitionQuadStartAd => 'ঘ–ক বাহু (উত্তর)';

  @override
  String get partitionQuadStartBc => 'খ–গ বাহু (দক্ষিণ)';

  @override
  String get partitionQuadStartAb => 'ক–খ বাহু (পূর্ব)';

  @override
  String get partitionQuadStartCd => 'গ–ঘ বাহু (পশ্চিম)';

  @override
  String get partitionQuadDiagTitle => 'কোন কর্ণের মাপ দেবেন?';

  @override
  String get partitionQuadDiagAc => 'ক–গ কর্ণ';

  @override
  String get partitionQuadDiagBd => 'খ–ঘ কর্ণ';

  @override
  String get partitionQuadLabelDiagonalBd => 'খ–ঘ কর্ণ (ফুট)';

  @override
  String get partitionQuadCornerTitle => 'অংশ ১ কোন কোণ থেকে শুরু হবে?';

  @override
  String partitionQuadFromCorner(String corner) {
    return '$corner কোণ থেকে';
  }

  @override
  String partitionQuadNote(String corner, String side) {
    return 'অংশ ১ $corner কোণ থেকে শুরু; দূরত্ব $side ধরে গোনা';
  }

  @override
  String partitionQuadSideName(String from, String to) {
    return '$from–$to বাহু';
  }

  @override
  String backupExtraPartitions(String count) {
    return 'সেভ করা বাটোয়ারা: $countটি।';
  }

  @override
  String restorePartitions(String count) {
    return 'বাটোয়ারা ফিরেছে: $countটি।';
  }

  @override
  String get historyCreatePlot => 'এই হিসাব থেকে প্লট বানান';
}
