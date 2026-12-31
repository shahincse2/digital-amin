// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Digital Amin';

  @override
  String get splashTagline => 'Land measurement, made simple';

  @override
  String get navHome => 'Home';

  @override
  String get navCalculate => 'Calculate';

  @override
  String get navPlot => 'Plots';

  @override
  String get navConvert => 'Convert';

  @override
  String get navMore => 'More';

  @override
  String get homeTagline => 'Measure land easily and accurately';

  @override
  String get newCalculation => 'New Calculation';

  @override
  String get plotRecords => 'Plot Records';

  @override
  String get unitConverter => 'Unit Converter';

  @override
  String get history => 'History';

  @override
  String get recentCalculations => 'Recent Calculations';

  @override
  String get seeAll => 'See all';

  @override
  String get noRecentCalculations => 'No calculations yet';

  @override
  String get noRecentCalculationsHint =>
      'Tap \"New Calculation\" above to make your first one.';

  @override
  String get more => 'More';

  @override
  String get recordsAndHistory => 'Records & History';

  @override
  String get measurementHistory => 'Measurement History';

  @override
  String get favorites => 'Favorites';

  @override
  String get settingsCategory => 'Settings';

  @override
  String get settingsTitle => 'Language & Land Units';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageHint => 'Choose the language of the app.';

  @override
  String get languageBangla => 'বাংলা';

  @override
  String get languageBanglaDescription =>
      'App and numbers in Bangla (e.g. ১২৩.৪৫)';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageEnglishDescription =>
      'App and numbers in English (e.g. 123.45)';

  @override
  String get bighaTitle => 'Bigha definition';

  @override
  String get kaniTitle => 'Kani definition';

  @override
  String get definitionHint => 'Choose the one used in your area.';

  @override
  String get optionGovernment => 'Government formula';

  @override
  String get optionBigha33 => 'Exactly 33 shotok';

  @override
  String get optionKani40 => 'Exactly 40 shotok';

  @override
  String get bighaGovernmentDescription =>
      '1 bigha = 14,400 sq ft (about 33.06 shotok)';

  @override
  String get bighaShotokDescription =>
      '1 bigha = 33 shotok = 14,374.8 sq ft (33,000 sq links)';

  @override
  String get kaniGovernmentDescription =>
      '1 kani = 120 sq nol (8-hat nol) = 17,280 sq ft (about 39.67 shotok)';

  @override
  String get kaniShotokDescription => '1 kani = 40 shotok = 17,424 sq ft';

  @override
  String get settingsNote =>
      'Changes apply to new calculations and conversions. Values of already saved plots will not change. The government land office\'s record is final.';

  @override
  String get bannerHint =>
      'Tap to open settings and change the bigha and kani values';

  @override
  String bannerText(String bigha, String kani) {
    return '1 bigha = $bigha sq ft, 1 kani = $kani sq ft';
  }

  @override
  String get bannerChange => 'Change';

  @override
  String get commonBack => 'Back';

  @override
  String get commonAddNew => 'Add new';

  @override
  String get commonButton => 'Button';

  @override
  String get commonClose => 'Close';

  @override
  String get commonRetry => 'Try again';

  @override
  String get commonClear => 'Clear';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonSave => 'Save';

  @override
  String get commonAll => 'All';

  @override
  String get splashWait => 'Please wait…';

  @override
  String splashVersion(String version) {
    return 'Version $version';
  }

  @override
  String get converterTitle => 'Land Unit Converter';

  @override
  String get converterSelectUnit => 'Select unit and amount:';

  @override
  String get converterAmountLabel => 'Enter amount';

  @override
  String get converterResultsTitle => 'Converted results (tap for details):';

  @override
  String converterDetailTitle(String unit) {
    return 'Detailed conversion of 1 $unit';
  }

  @override
  String get converterErrorInvalid => 'Enter a valid number.';

  @override
  String get converterErrorNegative => 'Negative numbers are not allowed.';

  @override
  String get converterErrorFailed => 'Something went wrong during conversion.';

  @override
  String get unitSquareFeet => 'Square Feet';

  @override
  String get unitSquareFeetShort => 'sq ft';

  @override
  String get unitSquareMeter => 'Square Meter';

  @override
  String get unitSquareMeterShort => 'sq m';

  @override
  String get unitSquareYard => 'Square Yard';

  @override
  String get unitSquareYardShort => 'sq yd';

  @override
  String get unitSquareHat => 'Square Hat';

  @override
  String get unitSquareHatShort => 'sq hat';

  @override
  String get unitShotok => 'Shotok / Decimal';

  @override
  String get unitShotokShort => 'shotok';

  @override
  String get unitAcre => 'Acre';

  @override
  String get unitAcreShort => 'acre';

  @override
  String get unitHectare => 'Hectare';

  @override
  String get unitHectareShort => 'hectare';

  @override
  String get unitBigha => 'Bigha';

  @override
  String get unitBighaShort => 'bigha';

  @override
  String get unitKatha => 'Katha';

  @override
  String get unitKathaShort => 'katha';

  @override
  String get unitChotak => 'Chotak';

  @override
  String get unitChotakShort => 'chotak';

  @override
  String get unitKani => 'Kani (120 sq nol)';

  @override
  String get unitKaniShort => 'kani';

  @override
  String get unitGonda => 'Gonda';

  @override
  String get unitGondaShort => 'gonda';

  @override
  String get unitKora => 'Kora';

  @override
  String get unitKoraShort => 'kora';

  @override
  String get unitKranti => 'Kranti';

  @override
  String get unitKrantiShort => 'kranti';

  @override
  String get unitTil => 'Til';

  @override
  String get unitTilShort => 'til';

  @override
  String get unitSquareNol => 'Square Nol (4-hat nol)';

  @override
  String get unitSquareNolShort => 'sq nol';

  @override
  String get unitSquareNolEight => 'Square Nol (8-hat nol)';

  @override
  String get unitSquareNolEightShort => 'sq nol (8-hat)';

  @override
  String get historyTitle => 'Measurement History';

  @override
  String get historyEmpty => 'No measurement history';

  @override
  String get historyFilterLinked => 'Linked';

  @override
  String get historyFilterNotLinked => 'Not linked';

  @override
  String historyLinkedTo(String dag) {
    return 'Linked to plot no. $dag';
  }

  @override
  String get historyNotLinked => 'Not linked';

  @override
  String get historyFavoriteRemove => 'Remove from favorites';

  @override
  String get historyFavoriteAdd => 'Add to favorites';

  @override
  String historyTitleFeet(String time) {
    return 'Feet scale - $time';
  }

  @override
  String historyTitleGuniya(String time) {
    return 'Guniya scale - $time';
  }

  @override
  String historyTitleNol(String time) {
    return 'Nol (4 hat) - $time';
  }

  @override
  String get timeMorning => 'in the morning';

  @override
  String get timeNoon => 'at noon';

  @override
  String get timeAfternoon => 'in the afternoon';

  @override
  String get timeEvening => 'in the evening';

  @override
  String get timeNight => 'at night';

  @override
  String timeOfDay(String period, String time) {
    return '$time $period';
  }

  @override
  String dateMonthDay(String month, String day) {
    return '$month $day';
  }

  @override
  String get month1 => 'January';

  @override
  String get month2 => 'February';

  @override
  String get month3 => 'March';

  @override
  String get month4 => 'April';

  @override
  String get month5 => 'May';

  @override
  String get month6 => 'June';

  @override
  String get month7 => 'July';

  @override
  String get month8 => 'August';

  @override
  String get month9 => 'September';

  @override
  String get month10 => 'October';

  @override
  String get month11 => 'November';

  @override
  String get month12 => 'December';

  @override
  String shotokAmount(String value) {
    return '$value shotok';
  }

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String get favoritesEmpty => 'No favorite measurements';

  @override
  String get favoritesEmptyHint =>
      'Favorite measurements from History will appear here.';

  @override
  String get methodFeet => 'Feet';

  @override
  String get methodGuniya => 'Guniya';

  @override
  String get methodNol => 'Nol (4 hat)';

  @override
  String get methodNolShort => 'Nol';

  @override
  String get methodInputFeet => 'Measurement in feet';

  @override
  String get methodInputGuniya => 'Measurement in guniya';

  @override
  String get methodInputNol => 'Measurement in nol';

  @override
  String get methodHintFeet => 'Example: 62';

  @override
  String get methodHintGuniya => 'Example: 3.2';

  @override
  String get methodHintNol => 'Example: 10';

  @override
  String get fieldSemanticsFeet => 'Measurement in feet';

  @override
  String get fieldSemanticsGuniya => 'Measurement in guniya scale';

  @override
  String get fieldSemanticsNol => 'Measurement in nol';

  @override
  String get measureFeet => 'ft';

  @override
  String get measureInch => 'in';

  @override
  String get measureLink => 'link';

  @override
  String get measureNol => 'nol';

  @override
  String get measureHat => 'hat';

  @override
  String feetAndInch(String feet, String inches) {
    return '$feet ft $inches in';
  }

  @override
  String unitNoteGuniya(String feet) {
    return '1 link = $feet ft';
  }

  @override
  String unitNoteNol(String feet) {
    return '1 nol = $feet ft (4 hat)';
  }

  @override
  String get shapeRectangle => 'Rectangle';

  @override
  String get shapeSquare => 'Square';

  @override
  String get shapeTriangle => 'Triangle';

  @override
  String get shapeTrapezium => 'Trapezium';

  @override
  String get shapeCircle => 'Circle';

  @override
  String get shapePolygon => 'Irregular / Polygon';

  @override
  String get fieldLength => 'Length';

  @override
  String get fieldWidth => 'Width';

  @override
  String get fieldSide => 'One side';

  @override
  String get fieldBase => 'Base';

  @override
  String get fieldHeight => 'Height';

  @override
  String get fieldSide1 => 'Side 1';

  @override
  String get fieldSide2 => 'Side 2';

  @override
  String get fieldSide3 => 'Side 3';

  @override
  String get fieldParallel1 => 'First parallel side';

  @override
  String get fieldParallel2 => 'Second parallel side';

  @override
  String get fieldRadius => 'Radius';

  @override
  String get fieldNorth => 'North boundary';

  @override
  String get fieldEast => 'East boundary';

  @override
  String get fieldSouth => 'South boundary';

  @override
  String get fieldWest => 'West boundary';

  @override
  String get fieldDiagonal => 'Diagonal';

  @override
  String fieldTriangleSide(String number, String side) {
    return 'Triangle $number — Side $side';
  }

  @override
  String fieldNumbered(String label, String number) {
    return '$label $number';
  }

  @override
  String errMissingField(String field) {
    return 'Measurement for $field was not found.';
  }

  @override
  String errEnterField(String field) {
    return 'Enter the measurement for $field.';
  }

  @override
  String get errEmptyInput => 'Measurement fields cannot be empty.';

  @override
  String get errTriangleSides =>
      'These measurements cannot form a valid triangle. Please check them.';

  @override
  String get errAreaFailed =>
      'The area cannot be calculated from the given measurements.';

  @override
  String get errEnterLand => 'Enter the land measurements.';

  @override
  String get errEnterOnePart =>
      'Enter measurements for at least one land part.';

  @override
  String get errInvalidArea => 'Enter valid land measurements.';

  @override
  String get errTriangleInvalid => 'Enter valid triangle measurements.';

  @override
  String get errRectangleMode =>
      'Select the correct measurement mode for the rectangle.';

  @override
  String get errLengthWidth => 'Enter a valid length and width.';

  @override
  String errAtLeastOne(String label) {
    return 'Enter at least one $label.';
  }

  @override
  String get errBoundaryArea =>
      'The area cannot be calculated from the given boundary and diagonal measurements.';

  @override
  String get errPolygonSides =>
      'Enter the 3 side measurements for each triangle of the irregular land.';

  @override
  String errTrianglePrefix(String number, String message) {
    return 'Triangle $number: $message';
  }

  @override
  String errInvalidNumberText(String text) {
    return 'Enter a valid number: $text';
  }

  @override
  String get errNegativeMeasure => 'Negative measurements are not allowed.';

  @override
  String get errPolygonEmpty =>
      'Enter the side measurements of the triangles of the irregular land.';

  @override
  String errPartEmpty(String number, String shape) {
    return 'Enter the measurements for the $shape in part $number.';
  }

  @override
  String get errInputInvalid => 'The input is not valid.';

  @override
  String get errCalcFailed => 'Something went wrong during the calculation.';

  @override
  String get calcTitle => 'Land Measurement';

  @override
  String get calcMethodTitle => 'Measurement method';

  @override
  String get calcAddPart => 'Add another part';

  @override
  String get calcCalculate => 'Calculate';

  @override
  String get calcAddField => 'Add another measurement field';

  @override
  String get calcRemoveField => 'Remove this measurement field';

  @override
  String get calcPickShape => 'Select land shape';

  @override
  String calcPartTitle(String number) {
    return 'Land part $number';
  }

  @override
  String get calcRemovePart => 'Remove part';

  @override
  String get calcResetTooltip => 'Clear everything and start over';

  @override
  String get calcPolygonHelp =>
      'For irregular land, draw diagonals to split it into triangles. Enter the 3 side measurements of each triangle.';

  @override
  String get calcAddTriangle => 'Add another triangle';

  @override
  String calcRemoveTriangle(String number) {
    return 'Remove triangle $number';
  }

  @override
  String get modeLengthWidth => 'Length × Width';

  @override
  String get modeFourSides => '4 sides + diagonal';

  @override
  String get modeCalcType => 'Calculation type';

  @override
  String get modeBaseHeight => 'Base + Height';

  @override
  String get modeThreeSides => '3 sides';

  @override
  String get resultTitle => 'Calculation Result';

  @override
  String resultMethod(String method) {
    return 'Measurement method: $method';
  }

  @override
  String resultPart(String number, String shape) {
    return 'Part $number · $shape';
  }

  @override
  String squareFeetAmount(String value) {
    return '$value sq ft';
  }

  @override
  String resultTriangle(String number, String value) {
    return 'Triangle $number: $value sq ft';
  }

  @override
  String get summaryTitle => 'Result';

  @override
  String get summaryTotalSquareFeet => 'Total square feet';

  @override
  String get summaryBigha => 'Bigha';

  @override
  String get summaryKatha => 'Katha';

  @override
  String get summaryShotok => 'Shotok';

  @override
  String bighaAmount(String value) {
    return '$value bigha';
  }

  @override
  String kathaAmount(String value) {
    return '$value katha';
  }

  @override
  String get summaryTotalLand => 'Total land';

  @override
  String get plotLoadFailed => 'Could not load plots.';

  @override
  String get plotDetailsTitle => 'Plot Details';

  @override
  String get plotUpdated => 'Plot details updated.';

  @override
  String get plotSectionAdmin => 'Administrative location';

  @override
  String get plotSectionIdentity => 'Plot identity';

  @override
  String get plotSectionMeasurement => 'Measurement details';

  @override
  String get plotListNoMatch => 'Nothing found';

  @override
  String get plotListEmpty => 'No plot records';

  @override
  String get plotListNoMatchHint =>
      'Try another number or name, or change the chip above.';

  @override
  String get plotListEmptyHint =>
      'Save the dag number, owner name and measurements so you can find them easily later.';

  @override
  String plotDag(String number) {
    return 'Plot no. $number';
  }

  @override
  String get plotComplete => 'Complete';

  @override
  String get plotIncomplete => 'Incomplete';

  @override
  String plotKhatian(String number) {
    return 'Khatian $number';
  }

  @override
  String get plotNoAddress => 'No address given';

  @override
  String get plotNotGiven => 'Not given';

  @override
  String get timeJustNow => 'Just now';

  @override
  String timeMinutesAgo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString minutes ago',
      one: '1 minute ago',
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
      other: '$countString hours ago',
      one: '1 hour ago',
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
      other: '$countString days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String mouzaLabel(String name) {
    return 'Mouza $name';
  }

  @override
  String get infoDivision => 'Division';

  @override
  String get infoDistrict => 'District';

  @override
  String get infoUpazila => 'Upazila';

  @override
  String get infoUnion => 'Union';

  @override
  String get infoMouza => 'Mouza / Village';

  @override
  String get infoJl => 'JL number';

  @override
  String get infoDag => 'Plot (Dag) number';

  @override
  String get infoKhatian => 'Khatian number';

  @override
  String get infoOwner => 'Owner name';

  @override
  String get plotResultMissing => 'No calculation result found.';

  @override
  String get valSelectDivision => 'Select a division.';

  @override
  String get valSelectDistrict => 'Select a district.';

  @override
  String get valSelectUpazila => 'Select an upazila.';

  @override
  String get valSelectUnion => 'Select a union.';

  @override
  String get valCalculateFirst =>
      'First measure the land using the calculator.';

  @override
  String get valMethodMissing => 'The measurement method was not found.';

  @override
  String get plotSavedUpdated => 'Plot details updated successfully.';

  @override
  String get plotSavedNew => 'Plot saved successfully.';

  @override
  String get plotUpdateFailed => 'Could not update the plot.';

  @override
  String get plotSaveFailed => 'Could not save the plot.';

  @override
  String get plotEditTitle => 'Edit Plot';

  @override
  String get plotNewTitle => 'Add New Plot';

  @override
  String get plotLocationLoadFailed => 'Could not load administrative data.';

  @override
  String get hintDag => 'Plot (dag) no. *';

  @override
  String get hintKhatian => 'Khatian';

  @override
  String get formMeasureTitle => 'Land measurement';

  @override
  String get formAddViaCalculator => 'Add using calculator';

  @override
  String get formMeasureResult => 'Measurement result';

  @override
  String get formChange => 'Change';

  @override
  String formMethod(String method) {
    return 'Method: $method';
  }

  @override
  String get hintMouza => 'Mouza / Village (type or pick from the list)';

  @override
  String get helperUnionFirst => 'Select a union first';

  @override
  String jlLabel(String number) {
    return 'JL $number';
  }

  @override
  String get hintJlNo => 'JL no.';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get savePlot => 'Save plot';

  @override
  String get searchHintAll => 'Plot no., khatian, mouza or owner';

  @override
  String get searchHintDag => 'Enter plot (dag) number';

  @override
  String get searchHintKhatian => 'Enter khatian number';

  @override
  String get searchHintJl => 'Enter JL number';

  @override
  String get searchHintMouza => 'Enter mouza name';

  @override
  String get searchHintOwner => 'Enter owner name';

  @override
  String get scopeDag => 'Plot no.';

  @override
  String get scopeKhatian => 'Khatian';

  @override
  String get scopeJl => 'JL';

  @override
  String get scopeMouza => 'Mouza';

  @override
  String get scopeOwner => 'Owner';

  @override
  String get plotNoMeasurement => 'No measurement details';

  @override
  String plotMeasureMethod(String method) {
    return 'Measurement method: $method';
  }

  @override
  String plotPartTitle(String number, String shape) {
    return 'Part $number • $shape';
  }

  @override
  String get plotLegacyTitle => 'Measurements';

  @override
  String triangleHeading(String number) {
    return 'Triangle $number';
  }

  @override
  String get aboutTitle => 'About the app';

  @override
  String get aboutAppSummary =>
      'Digital Amin works out land area from measurements, converts between land units, and keeps your plot records on your phone.';

  @override
  String get aboutNoticeTitle => 'Important notice';

  @override
  String get aboutNoticeBody =>
      'The results in this app are for guidance only. The records of the government land office are final. Before buying, selling, registering or disputing land, check with the land office or an experienced surveyor (amin).';

  @override
  String get aboutRulesTitle => 'How we calculate';

  @override
  String get aboutRulesBody =>
      'Area and unit values follow the rules published by the Ministry of Land, Government of Bangladesh (minland.gov.bd). When all three sides of a triangle are given, the area is found with Heron formula.';

  @override
  String get aboutVariantsTitle => 'Bigha and kani values';

  @override
  String get aboutVariantsBody =>
      'The value of a bigha and a kani differs from area to area. Choose your area\'s value in Settings and all results will use it.';

  @override
  String get aboutPrivacyTitle => 'Your data';

  @override
  String get aboutPrivacyBody =>
      'Your plots, history and favourites are stored only on your phone. The app sends nothing over the internet and needs no account.';

  @override
  String get shareButton => 'Share';

  @override
  String get shareFailed => 'Could not share. Please try again.';

  @override
  String get shareDisclaimer =>
      'Approximate result. The government land office record is final.';

  @override
  String get backupTitle => 'Backup & restore';

  @override
  String get backupIntro =>
      'Keep all your plots and calculation history in one file. If you change phones or remove the app, you can bring everything back from that file.';

  @override
  String backupCounts(String plots, String history) {
    return 'This phone has $plots plots and $history calculations.';
  }

  @override
  String get backupCreateTitle => 'Create a backup file';

  @override
  String get backupCreateHint =>
      'Send the file to WhatsApp, email or Google Drive to keep it safe.';

  @override
  String get backupCreateButton => 'Create backup and send';

  @override
  String get backupRestoreTitle => 'Restore from a backup';

  @override
  String get backupRestoreHint =>
      'Choose a backup file. Nothing on this phone is deleted. The file\'s records are added, and if the same plot or calculation already exists, the file\'s version replaces it.';

  @override
  String get backupRestoreButton => 'Choose a file and restore';

  @override
  String get backupBusy => 'Please wait…';

  @override
  String get backupShareText => 'Digital Amin backup';

  @override
  String backupCreated(String plots, String history) {
    return 'Backup file created ($plots plots, $history calculations). Keep the file somewhere safe.';
  }

  @override
  String get backupEmpty =>
      'There is nothing to back up yet. Save a plot or a calculation first.';

  @override
  String get backupFailed => 'Could not create the backup. Please try again.';

  @override
  String restoreDone(String plots, String history) {
    return 'Restored: $plots plots and $history calculations.';
  }

  @override
  String restoreSkipped(String count) {
    return '$count records could not be read and were skipped.';
  }

  @override
  String get restoreNothing => 'The file has no plots or calculations.';

  @override
  String get restoreNotBackup => 'This is not a Digital Amin backup file.';

  @override
  String get restoreTooNew =>
      'This file is from a newer version of the app. Please update the app first.';

  @override
  String get restoreCorrupt =>
      'The file is damaged or incomplete. Nothing was restored.';

  @override
  String get restoreFailed => 'Could not restore. Please try again.';

  @override
  String get plotDelete => 'Delete plot';

  @override
  String get plotDeleted => 'Plot deleted.';

  @override
  String get plotUndo => 'Undo';

  @override
  String get plotDeleteFailed => 'Could not delete the plot. Please try again.';

  @override
  String get backupTextTitle => 'Using copy and paste';

  @override
  String get backupTextHint =>
      'Use this if choosing a file is difficult. Copy the backup text and send it to yourself on WhatsApp or save it in a note. When needed, copy that text again and restore it here.';

  @override
  String get backupCopyButton => 'Copy backup text';

  @override
  String get backupPasteButton => 'Restore from copied text';

  @override
  String backupCopied(String plots, String history) {
    return 'Backup text copied ($plots plots, $history calculations). Now paste it into WhatsApp or a note to keep it.';
  }

  @override
  String get restoreClipboardEmpty =>
      'No copied text was found. Copy the backup text first.';

  @override
  String get incomingBackupTitle => 'Backup file found';

  @override
  String incomingBackupBody(String plots, String history) {
    return 'This file has $plots plots and $history calculations. Restore them? Nothing on this phone will be deleted.';
  }

  @override
  String get incomingBackupYes => 'Restore';

  @override
  String get incomingBackupNo => 'Not now';

  @override
  String get backupMenu => 'Backup';

  @override
  String get restoreMenu => 'Restore';

  @override
  String get backupChooseTitle => 'Where do you want to keep the backup?';

  @override
  String get backupToDevice => 'Save to the Downloads folder';

  @override
  String get backupToShare => 'Send via WhatsApp, email or Drive';

  @override
  String backupSavedToDevice(String path, String plots, String history) {
    return 'Backup saved: $path ($plots plots, $history calculations).';
  }

  @override
  String get plotDeleteConfirmTitle => 'Delete this plot?';

  @override
  String get plotDeleteConfirmBody =>
      'All details of this plot will be removed. If it was a mistake, you can tap \"Undo\" within a few seconds.';

  @override
  String get plotDeleteYes => 'Yes, delete';

  @override
  String get plotDeleteNo => 'No, keep it';

  @override
  String get calcModeNormal => 'Normal calculation';

  @override
  String get calcModeFill => 'Find a side from total land';

  @override
  String get calcTargetTitle => 'Total land area';

  @override
  String get calcTargetHelp =>
      'Enter the total land, then type any one side below. The other side is filled in for you. You can still change that value yourself.';

  @override
  String get calcTargetShapes =>
      'Works for rectangle, square, circle, triangle (base and height) and trapezium.';

  @override
  String get historyDetailsTitle => 'Calculation details';

  @override
  String get historyDelete => 'Delete calculation';

  @override
  String get historyDeleteConfirmTitle => 'Delete this calculation?';

  @override
  String get historyDeleteConfirmBody =>
      'This calculation will be removed from the history. A plot linked to it will not be deleted. If it was a mistake, tap \"Undo\" within a few seconds.';

  @override
  String get historyDeleted => 'Calculation deleted.';

  @override
  String get historyDeleteFailed =>
      'Could not delete the calculation. Please try again.';

  @override
  String get onboardingTitle1 => 'Find your land area from measurements';

  @override
  String get onboardingBody1 =>
      'Enter the length and width to get the land area in bigha, katha, shotok and square feet. Pick the method you measure with: feet, guniya or nol.';

  @override
  String get onboardingTitle2 =>
      'Know the total land? The app finds the missing side';

  @override
  String get onboardingBody2 =>
      'For example the land is 5 shotok and the length is 68 feet, but the width is unknown. On the calculator choose \"Find a side from total land\", enter the total land and one side, and the app works out the width.';

  @override
  String get onboardingTitle3 => 'Keep your plots saved';

  @override
  String get onboardingBody3 =>
      'Save a plot with its dag number, owner name and measurements. Later you can find every plot in one place and send a calculation to others on WhatsApp.';

  @override
  String get onboardingTitle4 => 'Keep a backup so nothing is lost';

  @override
  String get onboardingBody4 =>
      'If you change your phone or delete the app, your data is gone. From the \"More\" tab make a backup and keep it in the Downloads folder, on WhatsApp or by email.';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingBack => 'Back';

  @override
  String get onboardingStart => 'Get started';

  @override
  String get onboardingDone => 'Got it';

  @override
  String get onboardingMenu => 'How to use';

  @override
  String onboardingPageOf(String current, String total) {
    return 'Step $current of $total';
  }

  @override
  String get historyEmptyHint =>
      'After you calculate on the Calculator tab, the results are kept here.';

  @override
  String get plotAddFirst => 'Add your first plot';

  @override
  String get calcTargetHelpShow => 'Show instructions';

  @override
  String get calcTargetHelpHide => 'Hide instructions';

  @override
  String calcFillTooLarge(String max, String unit, String target, String diff) {
    return 'These sides can make at most $max $unit, but this part\'s land is $target $unit (about $diff sq ft difference). The closest diagonal is filled by the app, so do not edit the diagonal box. Increase a side a little or reduce the land.';
  }

  @override
  String get calcFillNoFit =>
      'These measurements cannot add up to the total land. Please check the measurements or the total land.';

  @override
  String calcFillTooSmall(String min, String unit) {
    return 'These sides make at least $min $unit of land, but the total land is less than that. Reduce a side a little or increase the total land.';
  }

  @override
  String calcFillSkewed(String max, String unit, String target, String diff) {
    return 'These sides can make up to $max $unit, but this part\'s land is $target $unit (about $diff sq ft difference). The diagonal is filled, so the plot is assumed to be a little skewed. The diagonal box is filled by the app, so do not edit it. Please check the side measurements again.';
  }

  @override
  String get errorScreenTitle => 'Something went wrong';

  @override
  String get errorScreenHint =>
      'This part could not be shown. Go back and try again. Your saved data has not been deleted.';

  @override
  String get plotDagMissing => 'No plot number';

  @override
  String get valDag => 'The plot (dag) number is required.';

  @override
  String get aminProfileMenu => 'Amin profile';

  @override
  String get aminProfileTitle => 'Amin profile';

  @override
  String get aminProfileHint =>
      'This appears on reports as the preparer. Fields marked * are required; the rest are optional.';

  @override
  String get aminName => 'Amin name';

  @override
  String get aminFatherName => 'Father\'s name';

  @override
  String get aminMobile => 'Mobile number';

  @override
  String get aminOffice => 'Office or organisation';

  @override
  String get aminAddress => 'Address';

  @override
  String get aminLicenseNumber => 'License / registration number';

  @override
  String get aminLicenseAuthority => 'License issuing authority';

  @override
  String get aminNameRequired => 'Please enter the name.';

  @override
  String get aminMobileInvalid =>
      'Mobile number must be 11 digits (e.g. 01712345678).';

  @override
  String get aminSaved => 'Amin profile saved.';

  @override
  String get reportTitle => 'Land plot report';

  @override
  String get reportPreparedBy => 'Prepared by (Amin)';

  @override
  String reportGeneratedOn(String date) {
    return 'Created on: $date';
  }

  @override
  String plotPdfShareText(String dag) {
    return 'Land report for plot (dag) $dag (Digital Amin)';
  }

  @override
  String get plotPdfFailed => 'Could not create the PDF. Please try again.';

  @override
  String get aminMissingTitle => 'Amin profile is empty';

  @override
  String get aminMissingBody =>
      'To print your name and license on the report, complete your Amin profile first.';

  @override
  String get aminMissingFill => 'Fill in';

  @override
  String get aminMissingSkip => 'Share without it';

  @override
  String get aminFatherRequired => 'Please enter the father\'s name.';

  @override
  String get aminMobileRequired => 'Please enter the mobile number.';

  @override
  String get aminAddressRequired => 'Please enter the address.';

  @override
  String get aminLicenseRequired =>
      'Please enter the license or registration number.';

  @override
  String get plotShareChooseTitle => 'How do you want to share?';

  @override
  String get plotShareAsPdf => 'As a PDF file';

  @override
  String get plotShareAsText => 'As text';

  @override
  String reportDate(String date) {
    return 'Date: $date';
  }

  @override
  String get reportAmount => 'Land area';

  @override
  String get reportAppIntro =>
      'Digital Amin — land measurement, calculation and plot record app for Bangladesh';

  @override
  String get converterModeConvert => 'Convert units';

  @override
  String get landPriceTab => 'Land price';

  @override
  String get landPriceSavedList => 'Saved prices';

  @override
  String get landPriceHowMuchTitle => 'What is the land price?';

  @override
  String get landPriceAmountLabel => 'Price (Taka)';

  @override
  String get landPricePerUnitTitle => 'This price is for one:';

  @override
  String landPricePerUnitChip(String unit) {
    return 'per $unit';
  }

  @override
  String get landPriceQuantityTitle => 'How much land do you want to price?';

  @override
  String get landPriceQuantityLabel => 'Land amount';

  @override
  String get landPriceTotalTitle => 'Total price';

  @override
  String landPriceTaka(String amount) {
    return '$amount Taka';
  }

  @override
  String landPricePerShotok(String amount) {
    return 'Price per shotok: $amount Taka';
  }

  @override
  String get landPriceHint =>
      'Enter the price and the land amount to see the total here.';

  @override
  String get landPriceSave => 'Save to history';

  @override
  String get landPriceSavedDone => 'Saved';

  @override
  String get landPriceSavedMessage => 'Price calculation saved.';

  @override
  String get landPriceHistoryEmpty => 'No prices saved yet';

  @override
  String get landPriceHistoryEmptyHint =>
      'Calculate a price and tap \"Save to history\".';

  @override
  String landPriceRecordAmount(String amount, String unit) {
    return 'Land: $amount $unit';
  }

  @override
  String landPriceRecordRate(String price, String unit) {
    return 'Price: $price Taka per $unit';
  }

  @override
  String get landPriceDelete => 'Delete';

  @override
  String get landPriceDeleted => 'Calculation deleted.';

  @override
  String get landPriceUndo => 'Undo';

  @override
  String landPricePerKatha(String amount) {
    return 'Price per katha: $amount Taka';
  }

  @override
  String get guideTitle => 'How calculations work';

  @override
  String get guideIntro =>
      'See step by step, like working on paper, how the app calculates. Enter your own numbers and compare with your hand calculation.';

  @override
  String get guideRoundNote =>
      'Every step uses the full value; numbers are shown here up to 3 decimals.';

  @override
  String get guideSectionLength => 'Length units';

  @override
  String get guideSectionShape => 'Shapes';

  @override
  String get guideEnterNumbers =>
      'Enter numbers and the working will appear here.';

  @override
  String guideStepTitle(String n, String title) {
    return 'Step $n: $title';
  }

  @override
  String get guideAnswer => 'Answer';

  @override
  String get guideAmount => 'Amount';

  @override
  String get guideFromUnit => 'From unit';

  @override
  String get guideToUnit => 'To unit';

  @override
  String get guideConvStep1 => 'First, convert to square feet';

  @override
  String guideConvStep2(String unit) {
    return 'Now convert to $unit';
  }

  @override
  String get guideAlreadySqft => 'Already in square feet, nothing to do here.';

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
    return '1 $unit = $side ft × $side ft = $sqft';
  }

  @override
  String guideNoteBigha(String sqNol, String total) {
    return '1 bigha = 20 nol × 20 nol = 400 square nol; 1 square nol = $sqNol; 400 × $sqNol = $total';
  }

  @override
  String guideNoteBighaShotok(String shotok, String total) {
    return '1 bigha = 33 shotok; 33 × $shotok = $total';
  }

  @override
  String guideNoteKani(String sqNol, String total) {
    return '1 kani = 120 square nol (8-hat nol); 1 square nol = $sqNol; 120 × $sqNol = $total';
  }

  @override
  String guideNoteKaniShotok(String shotok, String total) {
    return '1 kani = 40 shotok; 40 × $shotok = $total';
  }

  @override
  String get guideLenStep1 => 'Convert each part to feet';

  @override
  String get guideLenStep2 => 'Add them up';

  @override
  String get guideLenStep3 => 'In feet and inches';

  @override
  String get guideShapeStep1 => 'Formula';

  @override
  String get guideShapeStep2 => 'Put in the numbers';

  @override
  String get guideShapeStep3 => 'In larger units';

  @override
  String get guideShapeFeetNote => 'Enter all lengths in feet.';

  @override
  String get guideFormulaRectangle => 'Area = length × width';

  @override
  String get guideFormulaSquare => 'Area = side × side';

  @override
  String get guideFormulaTriangle =>
      'Heron formula: s = (a + b + c) ÷ 2; area = √( s × (s − a) × (s − b) × (s − c) )';

  @override
  String get guideFormulaTrapezium =>
      'Area = (parallel side 1 + parallel side 2) × height ÷ 2';

  @override
  String get guideFormulaCircle =>
      'Area = π × radius × radius (π = 3.14159265)';

  @override
  String get guidePriceStep1 => 'Price per square foot';

  @override
  String get guidePriceStep2 => 'Land in square feet';

  @override
  String get guidePriceStep3 => 'Total price';

  @override
  String get guidePriceStep4 => 'For comparison';

  @override
  String get plotSectionBoundaries => 'Boundaries';

  @override
  String get boundaryNorth => 'North';

  @override
  String get boundarySouth => 'South';

  @override
  String get boundaryEast => 'East';

  @override
  String get boundaryWest => 'West';

  @override
  String get boundaryHelp =>
      'Optional. As written in a deed: road, pond, a neighbouring plot and so on.';

  @override
  String hintBoundary(String direction) {
    return 'What is on the $direction side';
  }

  @override
  String get partitionTitle => 'Land partition';

  @override
  String get partitionIntro =>
      'Enter the total land and each share. It shows what each person gets, what is left and whether the shares add up. Give the width to see where to place the boundary pillars.';

  @override
  String get partitionTotalTitle => 'Total land';

  @override
  String get partitionTotalLabel => 'Total land amount';

  @override
  String get partitionSharesTitle => 'Each share';

  @override
  String partitionShareTitle(String n) {
    return 'Share $n';
  }

  @override
  String get partitionShareLabel => 'Amount of this share';

  @override
  String get partitionAddShare => 'Add another share';

  @override
  String get partitionRemoveShare => 'Remove this share';

  @override
  String get partitionResultTitle => 'Result';

  @override
  String get partitionEnterTotal => 'Enter the total land amount.';

  @override
  String get partitionEnterShare => 'Enter at least one share.';

  @override
  String get partitionBalanced => 'The shares add up exactly ✓';

  @override
  String partitionRemaining(String amount) {
    return 'Land left over: $amount';
  }

  @override
  String partitionOver(String amount) {
    return 'The shares are $amount more than the total land (!)';
  }

  @override
  String partitionSummaryTotal(String amount) {
    return 'Total land: $amount';
  }

  @override
  String partitionSummaryGiven(String amount) {
    return 'Shared out: $amount';
  }

  @override
  String get partitionDisclaimer =>
      'This is only arithmetic. Legal shares are decided by a court or a lawyer.';

  @override
  String get partitionFixedTitle => 'Which side stays fixed? (optional)';

  @override
  String get partitionFixedHelp =>
      'Choose the side whose size stays the same and enter it in feet. The app shows how many feet to cut on the other side and where the pillars go.';

  @override
  String get partitionSideWidth => 'Width stays fixed';

  @override
  String get partitionSideLength => 'Length stays fixed';

  @override
  String get partitionFixedLabelWidth => 'Width (feet)';

  @override
  String get partitionFixedLabelLength => 'Length (feet)';

  @override
  String partitionDiagramLabel(String fixed, String cut) {
    return 'Picture: $fixed stays, cut along the $cut direction';
  }

  @override
  String partitionCutDirection(String cut) {
    return 'Cut along the $cut direction';
  }

  @override
  String get partitionWordWidth => 'width';

  @override
  String get partitionWordLength => 'length';

  @override
  String partitionFeet(String feet) {
    return '$feet ft';
  }

  @override
  String partitionFixedValue(String side, String feet) {
    return '$side $feet ft (stays fixed)';
  }

  @override
  String get partitionPillarNote => 'Pillar to pillar distance (ft)';

  @override
  String get partitionRemainingTitle => 'Left';

  @override
  String backupExtraPrices(String count) {
    return 'Saved price calculations: $count.';
  }

  @override
  String get backupExtraProfile => 'Amin profile included.';

  @override
  String restorePrices(String count) {
    return 'Price calculations restored: $count.';
  }

  @override
  String get restoreProfile => 'Amin profile restored.';

  @override
  String get reportCalcTitle => 'Land measurement';

  @override
  String get reportMethodLabel => 'Method';

  @override
  String get reportInfoDate => 'Date';

  @override
  String get reportCalcInfo => 'Calculation details';

  @override
  String get reportArea => 'Area';

  @override
  String get reportCalcShareText => 'Land measurement (Digital Amin)';

  @override
  String get reportPartitionShareText => 'Land partition (Digital Amin)';

  @override
  String get partitionSaved => 'Partition saved';

  @override
  String get partitionSavedList => 'Saved partitions';

  @override
  String get partitionHistoryEmpty => 'No partitions saved yet';

  @override
  String get partitionHistoryEmptyHint =>
      'Calculate on the partition page and tap Save.';

  @override
  String partitionRecordTitle(String count) {
    return '$count shares';
  }

  @override
  String partitionRecordTotal(String amount) {
    return 'Total land: $amount';
  }

  @override
  String get partitionDelete => 'Delete this partition';

  @override
  String get partitionDeleted => 'Partition deleted';

  @override
  String get partitionOverTitle => 'Extra';

  @override
  String partitionReportSize(
    String side,
    String feet,
    String start,
    String end,
  ) {
    return '$side $feet ft: pillars at $start ft and $end ft';
  }

  @override
  String get partitionSaveFailed => 'Could not save the partition.';

  @override
  String get partitionShapeTitle => 'Shape and size of the plot';

  @override
  String get partitionShapeRectangle => 'Rectangle';

  @override
  String get partitionShapeTrapezoid => 'Trapezoid';

  @override
  String get partitionShapeTriangle => 'Triangle';

  @override
  String get partitionShapeHelpTrapezoid =>
      'Enter the two sides that face each other and run side by side without ever meeting. Each share is cut in the same proportion on both sides.';

  @override
  String get partitionShapeHelpTriangle =>
      'Enter the length of the side the shares sit along (the base). A line is drawn from each cut on the base to the opposite corner.';

  @override
  String get partitionSideFirstLabel =>
      'Length of the 1st parallel side (feet)';

  @override
  String get partitionSideSecondLabel =>
      'Length of the 2nd parallel side (feet)';

  @override
  String get partitionBaseLabel => 'Length of the base (feet)';

  @override
  String get partitionTaperSideFirst => 'Side 1';

  @override
  String get partitionTaperSideSecond => 'Side 2';

  @override
  String get partitionTaperBase => 'Base';

  @override
  String partitionTaperLine(
    String side,
    String length,
    String start,
    String end,
  ) {
    return '$side $length ft: pillars $start–$end';
  }

  @override
  String get partitionGivenTitle => 'Shared out';

  @override
  String partitionPartners(String count) {
    return 'Partners: $count';
  }

  @override
  String get partitionShapeQuadrilateral => 'Quadrilateral';

  @override
  String get partitionShapeHelpQuad =>
      'Enter the four sides and the A-C diagonal in feet. The diagonal is the straight distance from corner A to corner C. Plots are cut from the A-D side towards the B-C side.';

  @override
  String get partitionQuadLabelAB => 'A-B side (feet)';

  @override
  String get partitionQuadLabelBC => 'B-C side (feet)';

  @override
  String get partitionQuadLabelCD => 'C-D side (feet)';

  @override
  String get partitionQuadLabelDA => 'D-A side (feet)';

  @override
  String get partitionQuadLabelDiagonal => 'A-C diagonal (feet)';

  @override
  String get partitionQuadInvalid =>
      'These measures do not make a quadrilateral. Please check them, especially the diagonal.';

  @override
  String get partitionQuadDiagramLabel =>
      'Quadrilateral sketch: corners A, B, C, D and the diagonal from A to C';

  @override
  String get partitionCornerA => 'A';

  @override
  String get partitionCornerB => 'B';

  @override
  String get partitionCornerC => 'C';

  @override
  String get partitionCornerD => 'D';

  @override
  String get partitionQuadSideFirst => 'A-B side';

  @override
  String get partitionQuadSideSecond => 'C-D side';

  @override
  String partitionTaperCutLine(String length) {
    return 'Cutting line at end $length feet';
  }

  @override
  String partitionAreaOnly(String area) {
    return 'Land from the measures: $area. Enter the total land to compare.';
  }

  @override
  String partitionAreaMatch(String area) {
    return 'Land from the measures: $area. Matches the total land.';
  }

  @override
  String partitionAreaLess(String area, String diff) {
    return 'Land from the measures: $area. It is $diff less than the total land. Increase the side measures or check the total.';
  }

  @override
  String partitionAreaMore(String area, String diff) {
    return 'Land from the measures: $area. It is $diff more than the total land. Reduce the side measures or check the total.';
  }

  @override
  String get partitionQuadSideThird => 'B-C side';

  @override
  String get partitionQuadSideFourth => 'D-A side';

  @override
  String get partitionQuadStartTitle =>
      'Which side should every share touch? (the road side)';

  @override
  String get partitionQuadStartAd => 'D-A side (North)';

  @override
  String get partitionQuadStartBc => 'B-C side (South)';

  @override
  String get partitionQuadStartAb => 'A-B side (East)';

  @override
  String get partitionQuadStartCd => 'C-D side (West)';

  @override
  String get partitionQuadDiagTitle => 'Which diagonal will you measure?';

  @override
  String get partitionQuadDiagAc => 'A-C diagonal';

  @override
  String get partitionQuadDiagBd => 'B-D diagonal';

  @override
  String get partitionQuadLabelDiagonalBd => 'B-D diagonal (feet)';

  @override
  String get partitionQuadCornerTitle =>
      'Which corner should share 1 start from?';

  @override
  String partitionQuadFromCorner(String corner) {
    return 'From corner $corner';
  }

  @override
  String partitionQuadNote(String corner, String side) {
    return 'Share 1 starts at corner $corner; distances run along the $side';
  }

  @override
  String partitionQuadSideName(String from, String to) {
    return '$from-$to side';
  }

  @override
  String backupExtraPartitions(String count) {
    return 'Saved partitions: $count.';
  }

  @override
  String restorePartitions(String count) {
    return 'Partitions restored: $count.';
  }

  @override
  String get historyCreatePlot => 'Create a plot from this calculation';
}
