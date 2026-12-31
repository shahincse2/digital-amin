import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('bn'),
    Locale('en'),
  ];

  /// অ্যাপের নাম
  ///
  /// In bn, this message translates to:
  /// **'ডিজিটাল আমিন'**
  String get appName;

  /// No description provided for @splashTagline.
  ///
  /// In bn, this message translates to:
  /// **'জমির মাপ, সহজ হিসাব'**
  String get splashTagline;

  /// No description provided for @navHome.
  ///
  /// In bn, this message translates to:
  /// **'হোম'**
  String get navHome;

  /// No description provided for @navCalculate.
  ///
  /// In bn, this message translates to:
  /// **'হিসাব'**
  String get navCalculate;

  /// No description provided for @navPlot.
  ///
  /// In bn, this message translates to:
  /// **'প্লট'**
  String get navPlot;

  /// No description provided for @navConvert.
  ///
  /// In bn, this message translates to:
  /// **'রূপান্তর'**
  String get navConvert;

  /// No description provided for @navMore.
  ///
  /// In bn, this message translates to:
  /// **'আরও'**
  String get navMore;

  /// No description provided for @homeTagline.
  ///
  /// In bn, this message translates to:
  /// **'জমির মাপ, সহজে ও নির্ভুলভাবে'**
  String get homeTagline;

  /// No description provided for @newCalculation.
  ///
  /// In bn, this message translates to:
  /// **'নতুন হিসাব'**
  String get newCalculation;

  /// No description provided for @plotRecords.
  ///
  /// In bn, this message translates to:
  /// **'প্লট রেকর্ড'**
  String get plotRecords;

  /// No description provided for @unitConverter.
  ///
  /// In bn, this message translates to:
  /// **'একক রূপান্তর'**
  String get unitConverter;

  /// No description provided for @history.
  ///
  /// In bn, this message translates to:
  /// **'ইতিহাস'**
  String get history;

  /// No description provided for @recentCalculations.
  ///
  /// In bn, this message translates to:
  /// **'সাম্প্রতিক হিসাব'**
  String get recentCalculations;

  /// No description provided for @seeAll.
  ///
  /// In bn, this message translates to:
  /// **'সব দেখুন'**
  String get seeAll;

  /// No description provided for @noRecentCalculations.
  ///
  /// In bn, this message translates to:
  /// **'এখনো কোনো হিসাব করা হয়নি'**
  String get noRecentCalculations;

  /// No description provided for @noRecentCalculationsHint.
  ///
  /// In bn, this message translates to:
  /// **'উপরের \"নতুন হিসাব\" চেপে প্রথম হিসাব করুন।'**
  String get noRecentCalculationsHint;

  /// No description provided for @more.
  ///
  /// In bn, this message translates to:
  /// **'আরও'**
  String get more;

  /// No description provided for @recordsAndHistory.
  ///
  /// In bn, this message translates to:
  /// **'রেকর্ড ও ইতিহাস'**
  String get recordsAndHistory;

  /// No description provided for @measurementHistory.
  ///
  /// In bn, this message translates to:
  /// **'পরিমাপের ইতিহাস'**
  String get measurementHistory;

  /// No description provided for @favorites.
  ///
  /// In bn, this message translates to:
  /// **'পছন্দের তালিকা'**
  String get favorites;

  /// No description provided for @settingsCategory.
  ///
  /// In bn, this message translates to:
  /// **'সেটিংস'**
  String get settingsCategory;

  /// No description provided for @settingsTitle.
  ///
  /// In bn, this message translates to:
  /// **'ভাষা ও জমির এককের ধরন'**
  String get settingsTitle;

  /// No description provided for @languageTitle.
  ///
  /// In bn, this message translates to:
  /// **'ভাষা'**
  String get languageTitle;

  /// No description provided for @languageHint.
  ///
  /// In bn, this message translates to:
  /// **'অ্যাপ কোন ভাষায় চলবে, বেছে নিন।'**
  String get languageHint;

  /// No description provided for @languageBangla.
  ///
  /// In bn, this message translates to:
  /// **'বাংলা'**
  String get languageBangla;

  /// No description provided for @languageBanglaDescription.
  ///
  /// In bn, this message translates to:
  /// **'অ্যাপ ও সংখ্যা বাংলায় (যেমন ১২৩.৪৫)'**
  String get languageBanglaDescription;

  /// No description provided for @languageEnglish.
  ///
  /// In bn, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageEnglishDescription.
  ///
  /// In bn, this message translates to:
  /// **'অ্যাপ ও সংখ্যা ইংরেজিতে (যেমন 123.45)'**
  String get languageEnglishDescription;

  /// No description provided for @bighaTitle.
  ///
  /// In bn, this message translates to:
  /// **'বিঘার হিসাব'**
  String get bighaTitle;

  /// No description provided for @kaniTitle.
  ///
  /// In bn, this message translates to:
  /// **'কানির হিসাব'**
  String get kaniTitle;

  /// No description provided for @definitionHint.
  ///
  /// In bn, this message translates to:
  /// **'আপনার এলাকায় যেভাবে চলে সেটি বেছে নিন।'**
  String get definitionHint;

  /// No description provided for @optionGovernment.
  ///
  /// In bn, this message translates to:
  /// **'সরকারি সূত্র'**
  String get optionGovernment;

  /// No description provided for @optionBigha33.
  ///
  /// In bn, this message translates to:
  /// **'ঠিক ৩৩ শতক'**
  String get optionBigha33;

  /// No description provided for @optionKani40.
  ///
  /// In bn, this message translates to:
  /// **'ঠিক ৪০ শতক'**
  String get optionKani40;

  /// No description provided for @bighaGovernmentDescription.
  ///
  /// In bn, this message translates to:
  /// **'১ বিঘা = ১৪,৪০০ বর্গফুট (প্রায় ৩৩.০৬ শতক)'**
  String get bighaGovernmentDescription;

  /// No description provided for @bighaShotokDescription.
  ///
  /// In bn, this message translates to:
  /// **'১ বিঘা = ৩৩ শতক = ১৪,৩৭৪.৮ বর্গফুট (৩৩,০০০ বর্গ লিংক)'**
  String get bighaShotokDescription;

  /// No description provided for @kaniGovernmentDescription.
  ///
  /// In bn, this message translates to:
  /// **'১ কানি = ১২০ বর্গ নল (৮ হাতের নল) = ১৭,২৮০ বর্গফুট (প্রায় ৩৯.৬৭ শতক)'**
  String get kaniGovernmentDescription;

  /// No description provided for @kaniShotokDescription.
  ///
  /// In bn, this message translates to:
  /// **'১ কানি = ৪০ শতক = ১৭,৪২৪ বর্গফুট'**
  String get kaniShotokDescription;

  /// No description provided for @settingsNote.
  ///
  /// In bn, this message translates to:
  /// **'পরিবর্তন নতুন হিসাব ও একক রূপান্তরে প্রযোজ্য হবে। আগে সংরক্ষিত প্লটের মান বদলাবে না। সরকারি ভূমি অফিসের রেকর্ডই চূড়ান্ত।'**
  String get settingsNote;

  /// No description provided for @bannerHint.
  ///
  /// In bn, this message translates to:
  /// **'বিঘা ও কানির মান বদলাতে ছুঁয়ে সেটিংস খুলুন'**
  String get bannerHint;

  /// রূপান্তর পাতার উপরের হলুদ বার। সংখ্যা আগেই ভাষার অঙ্কে সাজানো থাকে।
  ///
  /// In bn, this message translates to:
  /// **'১ বিঘা = {bigha} বর্গফুট, ১ কানি = {kani} বর্গফুট'**
  String bannerText(String bigha, String kani);

  /// No description provided for @bannerChange.
  ///
  /// In bn, this message translates to:
  /// **'বদলান'**
  String get bannerChange;

  /// No description provided for @commonBack.
  ///
  /// In bn, this message translates to:
  /// **'পেছনে যান'**
  String get commonBack;

  /// No description provided for @commonAddNew.
  ///
  /// In bn, this message translates to:
  /// **'নতুন যোগ করুন'**
  String get commonAddNew;

  /// No description provided for @commonButton.
  ///
  /// In bn, this message translates to:
  /// **'বাটন'**
  String get commonButton;

  /// No description provided for @commonClose.
  ///
  /// In bn, this message translates to:
  /// **'বন্ধ করুন'**
  String get commonClose;

  /// No description provided for @commonRetry.
  ///
  /// In bn, this message translates to:
  /// **'আবার চেষ্টা করুন'**
  String get commonRetry;

  /// No description provided for @commonClear.
  ///
  /// In bn, this message translates to:
  /// **'মুছুন'**
  String get commonClear;

  /// No description provided for @commonEdit.
  ///
  /// In bn, this message translates to:
  /// **'এডিট'**
  String get commonEdit;

  /// No description provided for @commonSave.
  ///
  /// In bn, this message translates to:
  /// **'সংরক্ষণ করুন'**
  String get commonSave;

  /// No description provided for @commonAll.
  ///
  /// In bn, this message translates to:
  /// **'সব'**
  String get commonAll;

  /// No description provided for @splashWait.
  ///
  /// In bn, this message translates to:
  /// **'একটু অপেক্ষা করুন…'**
  String get splashWait;

  /// No description provided for @splashVersion.
  ///
  /// In bn, this message translates to:
  /// **'সংস্করণ {version}'**
  String splashVersion(String version);

  /// No description provided for @converterTitle.
  ///
  /// In bn, this message translates to:
  /// **'ভূমি একক রূপান্তরকারী'**
  String get converterTitle;

  /// No description provided for @converterSelectUnit.
  ///
  /// In bn, this message translates to:
  /// **'ইউনিট এবং পরিমাণ নির্বাচন করুন:'**
  String get converterSelectUnit;

  /// No description provided for @converterAmountLabel.
  ///
  /// In bn, this message translates to:
  /// **'পরিমাণ ইনপুট দিন'**
  String get converterAmountLabel;

  /// No description provided for @converterResultsTitle.
  ///
  /// In bn, this message translates to:
  /// **'রূপান্তরিত ফলাফল (বিস্তারিত দেখতে ট্যাপ করুন):'**
  String get converterResultsTitle;

  /// No description provided for @converterDetailTitle.
  ///
  /// In bn, this message translates to:
  /// **'১ {unit} এর বিস্তারিত রূপান্তর'**
  String converterDetailTitle(String unit);

  /// No description provided for @converterErrorInvalid.
  ///
  /// In bn, this message translates to:
  /// **'সঠিক সংখ্যা লিখুন।'**
  String get converterErrorInvalid;

  /// No description provided for @converterErrorNegative.
  ///
  /// In bn, this message translates to:
  /// **'ঋণাত্মক সংখ্যা দেওয়া যাবে না।'**
  String get converterErrorNegative;

  /// No description provided for @converterErrorFailed.
  ///
  /// In bn, this message translates to:
  /// **'রূপান্তর করার সময় সমস্যা হয়েছে।'**
  String get converterErrorFailed;

  /// No description provided for @unitSquareFeet.
  ///
  /// In bn, this message translates to:
  /// **'বর্গফুট'**
  String get unitSquareFeet;

  /// No description provided for @unitSquareFeetShort.
  ///
  /// In bn, this message translates to:
  /// **'বর্গফুট'**
  String get unitSquareFeetShort;

  /// No description provided for @unitSquareMeter.
  ///
  /// In bn, this message translates to:
  /// **'বর্গমিটার'**
  String get unitSquareMeter;

  /// No description provided for @unitSquareMeterShort.
  ///
  /// In bn, this message translates to:
  /// **'বর্গমিটার'**
  String get unitSquareMeterShort;

  /// No description provided for @unitSquareYard.
  ///
  /// In bn, this message translates to:
  /// **'বর্গগজ'**
  String get unitSquareYard;

  /// No description provided for @unitSquareYardShort.
  ///
  /// In bn, this message translates to:
  /// **'বর্গগজ'**
  String get unitSquareYardShort;

  /// No description provided for @unitSquareHat.
  ///
  /// In bn, this message translates to:
  /// **'বর্গ হাত'**
  String get unitSquareHat;

  /// No description provided for @unitSquareHatShort.
  ///
  /// In bn, this message translates to:
  /// **'বর্গ হাত'**
  String get unitSquareHatShort;

  /// No description provided for @unitShotok.
  ///
  /// In bn, this message translates to:
  /// **'শতক / শতাংশ / ডেসিমেল'**
  String get unitShotok;

  /// No description provided for @unitShotokShort.
  ///
  /// In bn, this message translates to:
  /// **'শতক'**
  String get unitShotokShort;

  /// No description provided for @unitAcre.
  ///
  /// In bn, this message translates to:
  /// **'একর'**
  String get unitAcre;

  /// No description provided for @unitAcreShort.
  ///
  /// In bn, this message translates to:
  /// **'একর'**
  String get unitAcreShort;

  /// No description provided for @unitHectare.
  ///
  /// In bn, this message translates to:
  /// **'হেক্টর'**
  String get unitHectare;

  /// No description provided for @unitHectareShort.
  ///
  /// In bn, this message translates to:
  /// **'হেক্টর'**
  String get unitHectareShort;

  /// No description provided for @unitBigha.
  ///
  /// In bn, this message translates to:
  /// **'বিঘা'**
  String get unitBigha;

  /// No description provided for @unitBighaShort.
  ///
  /// In bn, this message translates to:
  /// **'বিঘা'**
  String get unitBighaShort;

  /// No description provided for @unitKatha.
  ///
  /// In bn, this message translates to:
  /// **'কাঠা'**
  String get unitKatha;

  /// No description provided for @unitKathaShort.
  ///
  /// In bn, this message translates to:
  /// **'কাঠা'**
  String get unitKathaShort;

  /// No description provided for @unitChotak.
  ///
  /// In bn, this message translates to:
  /// **'ছটাক'**
  String get unitChotak;

  /// No description provided for @unitChotakShort.
  ///
  /// In bn, this message translates to:
  /// **'ছটাক'**
  String get unitChotakShort;

  /// No description provided for @unitKani.
  ///
  /// In bn, this message translates to:
  /// **'কানি (১২০ বর্গ নল)'**
  String get unitKani;

  /// No description provided for @unitKaniShort.
  ///
  /// In bn, this message translates to:
  /// **'কানি'**
  String get unitKaniShort;

  /// No description provided for @unitGonda.
  ///
  /// In bn, this message translates to:
  /// **'গণ্ডা'**
  String get unitGonda;

  /// No description provided for @unitGondaShort.
  ///
  /// In bn, this message translates to:
  /// **'গণ্ডা'**
  String get unitGondaShort;

  /// No description provided for @unitKora.
  ///
  /// In bn, this message translates to:
  /// **'কড়া'**
  String get unitKora;

  /// No description provided for @unitKoraShort.
  ///
  /// In bn, this message translates to:
  /// **'কড়া'**
  String get unitKoraShort;

  /// No description provided for @unitKranti.
  ///
  /// In bn, this message translates to:
  /// **'ক্রান্তি'**
  String get unitKranti;

  /// No description provided for @unitKrantiShort.
  ///
  /// In bn, this message translates to:
  /// **'ক্রান্তি'**
  String get unitKrantiShort;

  /// No description provided for @unitTil.
  ///
  /// In bn, this message translates to:
  /// **'তিল'**
  String get unitTil;

  /// No description provided for @unitTilShort.
  ///
  /// In bn, this message translates to:
  /// **'তিল'**
  String get unitTilShort;

  /// No description provided for @unitSquareNol.
  ///
  /// In bn, this message translates to:
  /// **'বর্গ নল (৪ হাতের নল)'**
  String get unitSquareNol;

  /// No description provided for @unitSquareNolShort.
  ///
  /// In bn, this message translates to:
  /// **'বর্গ নল'**
  String get unitSquareNolShort;

  /// No description provided for @unitSquareNolEight.
  ///
  /// In bn, this message translates to:
  /// **'বর্গ নল (৮ হাতের নল)'**
  String get unitSquareNolEight;

  /// No description provided for @unitSquareNolEightShort.
  ///
  /// In bn, this message translates to:
  /// **'বর্গ নল (৮ হাত)'**
  String get unitSquareNolEightShort;

  /// No description provided for @historyTitle.
  ///
  /// In bn, this message translates to:
  /// **'পরিমাপের ইতিহাস'**
  String get historyTitle;

  /// No description provided for @historyEmpty.
  ///
  /// In bn, this message translates to:
  /// **'কোনো পরিমাপের ইতিহাস নেই'**
  String get historyEmpty;

  /// No description provided for @historyFilterLinked.
  ///
  /// In bn, this message translates to:
  /// **'যুক্ত'**
  String get historyFilterLinked;

  /// No description provided for @historyFilterNotLinked.
  ///
  /// In bn, this message translates to:
  /// **'যুক্ত করা হয়নি'**
  String get historyFilterNotLinked;

  /// No description provided for @historyLinkedTo.
  ///
  /// In bn, this message translates to:
  /// **'দাগ নং {dag}-এর সাথে যুক্ত'**
  String historyLinkedTo(String dag);

  /// No description provided for @historyNotLinked.
  ///
  /// In bn, this message translates to:
  /// **'যুক্ত করা হয়নি'**
  String get historyNotLinked;

  /// No description provided for @historyFavoriteRemove.
  ///
  /// In bn, this message translates to:
  /// **'পছন্দের তালিকা থেকে সরান'**
  String get historyFavoriteRemove;

  /// No description provided for @historyFavoriteAdd.
  ///
  /// In bn, this message translates to:
  /// **'পছন্দের তালিকায় রাখুন'**
  String get historyFavoriteAdd;

  /// No description provided for @historyTitleFeet.
  ///
  /// In bn, this message translates to:
  /// **'ফুট স্কেল - {time}'**
  String historyTitleFeet(String time);

  /// No description provided for @historyTitleGuniya.
  ///
  /// In bn, this message translates to:
  /// **'গুনিয়া স্কেল - {time}'**
  String historyTitleGuniya(String time);

  /// No description provided for @historyTitleNol.
  ///
  /// In bn, this message translates to:
  /// **'নল (৪ হাত) - {time}'**
  String historyTitleNol(String time);

  /// No description provided for @timeMorning.
  ///
  /// In bn, this message translates to:
  /// **'সকাল'**
  String get timeMorning;

  /// No description provided for @timeNoon.
  ///
  /// In bn, this message translates to:
  /// **'দুপুর'**
  String get timeNoon;

  /// No description provided for @timeAfternoon.
  ///
  /// In bn, this message translates to:
  /// **'বিকাল'**
  String get timeAfternoon;

  /// No description provided for @timeEvening.
  ///
  /// In bn, this message translates to:
  /// **'সন্ধ্যা'**
  String get timeEvening;

  /// No description provided for @timeNight.
  ///
  /// In bn, this message translates to:
  /// **'রাত'**
  String get timeNight;

  /// No description provided for @timeOfDay.
  ///
  /// In bn, this message translates to:
  /// **'{period} {time}'**
  String timeOfDay(String period, String time);

  /// No description provided for @dateMonthDay.
  ///
  /// In bn, this message translates to:
  /// **'{month}, {day}'**
  String dateMonthDay(String month, String day);

  /// No description provided for @month1.
  ///
  /// In bn, this message translates to:
  /// **'জানুয়ারি'**
  String get month1;

  /// No description provided for @month2.
  ///
  /// In bn, this message translates to:
  /// **'ফেব্রুয়ারি'**
  String get month2;

  /// No description provided for @month3.
  ///
  /// In bn, this message translates to:
  /// **'মার্চ'**
  String get month3;

  /// No description provided for @month4.
  ///
  /// In bn, this message translates to:
  /// **'এপ্রিল'**
  String get month4;

  /// No description provided for @month5.
  ///
  /// In bn, this message translates to:
  /// **'মে'**
  String get month5;

  /// No description provided for @month6.
  ///
  /// In bn, this message translates to:
  /// **'জুন'**
  String get month6;

  /// No description provided for @month7.
  ///
  /// In bn, this message translates to:
  /// **'জুলাই'**
  String get month7;

  /// No description provided for @month8.
  ///
  /// In bn, this message translates to:
  /// **'আগস্ট'**
  String get month8;

  /// No description provided for @month9.
  ///
  /// In bn, this message translates to:
  /// **'সেপ্টেম্বর'**
  String get month9;

  /// No description provided for @month10.
  ///
  /// In bn, this message translates to:
  /// **'অক্টোবর'**
  String get month10;

  /// No description provided for @month11.
  ///
  /// In bn, this message translates to:
  /// **'নভেম্বর'**
  String get month11;

  /// No description provided for @month12.
  ///
  /// In bn, this message translates to:
  /// **'ডিসেম্বর'**
  String get month12;

  /// No description provided for @shotokAmount.
  ///
  /// In bn, this message translates to:
  /// **'{value} শতক'**
  String shotokAmount(String value);

  /// No description provided for @favoritesTitle.
  ///
  /// In bn, this message translates to:
  /// **'পছন্দের তালিকা'**
  String get favoritesTitle;

  /// No description provided for @favoritesEmpty.
  ///
  /// In bn, this message translates to:
  /// **'কোনো পছন্দের পরিমাপ নেই'**
  String get favoritesEmpty;

  /// No description provided for @favoritesEmptyHint.
  ///
  /// In bn, this message translates to:
  /// **'ইতিহাস থেকে পছন্দের পরিমাপগুলো এখানে দেখতে পাবেন।'**
  String get favoritesEmptyHint;

  /// No description provided for @methodFeet.
  ///
  /// In bn, this message translates to:
  /// **'ফুট'**
  String get methodFeet;

  /// No description provided for @methodGuniya.
  ///
  /// In bn, this message translates to:
  /// **'গুনিয়া'**
  String get methodGuniya;

  /// No description provided for @methodNol.
  ///
  /// In bn, this message translates to:
  /// **'নল (৪ হাত)'**
  String get methodNol;

  /// No description provided for @methodNolShort.
  ///
  /// In bn, this message translates to:
  /// **'নল'**
  String get methodNolShort;

  /// No description provided for @methodInputFeet.
  ///
  /// In bn, this message translates to:
  /// **'ফুট/ফিট এর মাপ'**
  String get methodInputFeet;

  /// No description provided for @methodInputGuniya.
  ///
  /// In bn, this message translates to:
  /// **'গুনিয়া এর মাপ'**
  String get methodInputGuniya;

  /// No description provided for @methodInputNol.
  ///
  /// In bn, this message translates to:
  /// **'নল এর মাপ'**
  String get methodInputNol;

  /// No description provided for @methodHintFeet.
  ///
  /// In bn, this message translates to:
  /// **'উদাহরণঃ ৬২'**
  String get methodHintFeet;

  /// No description provided for @methodHintGuniya.
  ///
  /// In bn, this message translates to:
  /// **'উদাহরণঃ ৩.২'**
  String get methodHintGuniya;

  /// No description provided for @methodHintNol.
  ///
  /// In bn, this message translates to:
  /// **'উদাহরণঃ ১০'**
  String get methodHintNol;

  /// No description provided for @fieldSemanticsFeet.
  ///
  /// In bn, this message translates to:
  /// **'ফুট/ফিট এর মাপ'**
  String get fieldSemanticsFeet;

  /// No description provided for @fieldSemanticsGuniya.
  ///
  /// In bn, this message translates to:
  /// **'গুনিয়া স্কেলের মাপ'**
  String get fieldSemanticsGuniya;

  /// No description provided for @fieldSemanticsNol.
  ///
  /// In bn, this message translates to:
  /// **'নলের মাপ'**
  String get fieldSemanticsNol;

  /// No description provided for @measureFeet.
  ///
  /// In bn, this message translates to:
  /// **'ফুট'**
  String get measureFeet;

  /// No description provided for @measureInch.
  ///
  /// In bn, this message translates to:
  /// **'ইঞ্চি'**
  String get measureInch;

  /// No description provided for @measureLink.
  ///
  /// In bn, this message translates to:
  /// **'লিংক'**
  String get measureLink;

  /// No description provided for @measureNol.
  ///
  /// In bn, this message translates to:
  /// **'নল'**
  String get measureNol;

  /// No description provided for @measureHat.
  ///
  /// In bn, this message translates to:
  /// **'হাত'**
  String get measureHat;

  /// No description provided for @feetAndInch.
  ///
  /// In bn, this message translates to:
  /// **'{feet} ফুট {inches} ইঞ্চি'**
  String feetAndInch(String feet, String inches);

  /// No description provided for @unitNoteGuniya.
  ///
  /// In bn, this message translates to:
  /// **'১ লিংক = {feet} ফুট'**
  String unitNoteGuniya(String feet);

  /// No description provided for @unitNoteNol.
  ///
  /// In bn, this message translates to:
  /// **'১ নল = {feet} ফুট (৪ হাত)'**
  String unitNoteNol(String feet);

  /// No description provided for @shapeRectangle.
  ///
  /// In bn, this message translates to:
  /// **'আয়তক্ষেত্র'**
  String get shapeRectangle;

  /// No description provided for @shapeSquare.
  ///
  /// In bn, this message translates to:
  /// **'বর্গক্ষেত্র'**
  String get shapeSquare;

  /// No description provided for @shapeTriangle.
  ///
  /// In bn, this message translates to:
  /// **'ত্রিভুজ'**
  String get shapeTriangle;

  /// No description provided for @shapeTrapezium.
  ///
  /// In bn, this message translates to:
  /// **'ট্রাপিজিয়াম'**
  String get shapeTrapezium;

  /// No description provided for @shapeCircle.
  ///
  /// In bn, this message translates to:
  /// **'বৃত্ত'**
  String get shapeCircle;

  /// No description provided for @shapePolygon.
  ///
  /// In bn, this message translates to:
  /// **'অনিয়মিত/বহুভুজ'**
  String get shapePolygon;

  /// No description provided for @fieldLength.
  ///
  /// In bn, this message translates to:
  /// **'দৈর্ঘ্য'**
  String get fieldLength;

  /// No description provided for @fieldWidth.
  ///
  /// In bn, this message translates to:
  /// **'প্রস্থ'**
  String get fieldWidth;

  /// No description provided for @fieldSide.
  ///
  /// In bn, this message translates to:
  /// **'এক পাশ'**
  String get fieldSide;

  /// No description provided for @fieldBase.
  ///
  /// In bn, this message translates to:
  /// **'ভূমি'**
  String get fieldBase;

  /// No description provided for @fieldHeight.
  ///
  /// In bn, this message translates to:
  /// **'উচ্চতা'**
  String get fieldHeight;

  /// No description provided for @fieldSide1.
  ///
  /// In bn, this message translates to:
  /// **'বাহু ১'**
  String get fieldSide1;

  /// No description provided for @fieldSide2.
  ///
  /// In bn, this message translates to:
  /// **'বাহু ২'**
  String get fieldSide2;

  /// No description provided for @fieldSide3.
  ///
  /// In bn, this message translates to:
  /// **'বাহু ৩'**
  String get fieldSide3;

  /// No description provided for @fieldParallel1.
  ///
  /// In bn, this message translates to:
  /// **'প্রথম সমান্তরাল বাহু'**
  String get fieldParallel1;

  /// No description provided for @fieldParallel2.
  ///
  /// In bn, this message translates to:
  /// **'দ্বিতীয় সমান্তরাল বাহু'**
  String get fieldParallel2;

  /// No description provided for @fieldRadius.
  ///
  /// In bn, this message translates to:
  /// **'ব্যাসার্ধ'**
  String get fieldRadius;

  /// No description provided for @fieldNorth.
  ///
  /// In bn, this message translates to:
  /// **'উত্তর আইল'**
  String get fieldNorth;

  /// No description provided for @fieldEast.
  ///
  /// In bn, this message translates to:
  /// **'পূর্ব আইল'**
  String get fieldEast;

  /// No description provided for @fieldSouth.
  ///
  /// In bn, this message translates to:
  /// **'দক্ষিণ আইল'**
  String get fieldSouth;

  /// No description provided for @fieldWest.
  ///
  /// In bn, this message translates to:
  /// **'পশ্চিম আইল'**
  String get fieldWest;

  /// No description provided for @fieldDiagonal.
  ///
  /// In bn, this message translates to:
  /// **'কর্ণ'**
  String get fieldDiagonal;

  /// No description provided for @fieldTriangleSide.
  ///
  /// In bn, this message translates to:
  /// **'ত্রিভুজ {number} — বাহু {side}'**
  String fieldTriangleSide(String number, String side);

  /// No description provided for @fieldNumbered.
  ///
  /// In bn, this message translates to:
  /// **'{label} {number}'**
  String fieldNumbered(String label, String number);

  /// No description provided for @errMissingField.
  ///
  /// In bn, this message translates to:
  /// **'{field}-এর মাপ পাওয়া যায়নি।'**
  String errMissingField(String field);

  /// No description provided for @errEnterField.
  ///
  /// In bn, this message translates to:
  /// **'{field}-এর মাপ দিন।'**
  String errEnterField(String field);

  /// No description provided for @errEmptyInput.
  ///
  /// In bn, this message translates to:
  /// **'মাপের ঘর খালি রাখা যাবে না।'**
  String get errEmptyInput;

  /// No description provided for @errTriangleSides.
  ///
  /// In bn, this message translates to:
  /// **'আইল ও কর্ণের মাপ দিয়ে বৈধ ত্রিভুজ তৈরি হচ্ছে না। মাপগুলো যাচাই করুন।'**
  String get errTriangleSides;

  /// No description provided for @errAreaFailed.
  ///
  /// In bn, this message translates to:
  /// **'প্রদত্ত মাপ দিয়ে ক্ষেত্রফল নির্ণয় করা যাচ্ছে না।'**
  String get errAreaFailed;

  /// No description provided for @errEnterLand.
  ///
  /// In bn, this message translates to:
  /// **'জমির মাপ দিন।'**
  String get errEnterLand;

  /// No description provided for @errEnterOnePart.
  ///
  /// In bn, this message translates to:
  /// **'কমপক্ষে একটি জমির অংশের মাপ দিন।'**
  String get errEnterOnePart;

  /// No description provided for @errInvalidArea.
  ///
  /// In bn, this message translates to:
  /// **'সঠিক জমির মাপ দিন।'**
  String get errInvalidArea;

  /// No description provided for @errTriangleInvalid.
  ///
  /// In bn, this message translates to:
  /// **'ত্রিভুজের সঠিক মাপ দিন।'**
  String get errTriangleInvalid;

  /// No description provided for @errRectangleMode.
  ///
  /// In bn, this message translates to:
  /// **'আয়তক্ষেত্রের জন্য সঠিক পরিমাপ পদ্ধতি নির্বাচন করুন।'**
  String get errRectangleMode;

  /// No description provided for @errLengthWidth.
  ///
  /// In bn, this message translates to:
  /// **'সঠিক দৈর্ঘ্য ও প্রস্থের মাপ দিন।'**
  String get errLengthWidth;

  /// No description provided for @errAtLeastOne.
  ///
  /// In bn, this message translates to:
  /// **'কমপক্ষে একটি {label} দিন।'**
  String errAtLeastOne(String label);

  /// No description provided for @errBoundaryArea.
  ///
  /// In bn, this message translates to:
  /// **'প্রদত্ত আইল ও কর্ণের মাপ দিয়ে বৈধ জমির ক্ষেত্রফল নির্ণয় করা যাচ্ছে না।'**
  String get errBoundaryArea;

  /// No description provided for @errPolygonSides.
  ///
  /// In bn, this message translates to:
  /// **'অনিয়মিত জমির প্রতিটি ত্রিভুজের ৩টি বাহুর মাপ দিন।'**
  String get errPolygonSides;

  /// No description provided for @errTrianglePrefix.
  ///
  /// In bn, this message translates to:
  /// **'ত্রিভুজ {number}: {message}'**
  String errTrianglePrefix(String number, String message);

  /// No description provided for @errInvalidNumberText.
  ///
  /// In bn, this message translates to:
  /// **'সঠিক সংখ্যা লিখুন: {text}'**
  String errInvalidNumberText(String text);

  /// No description provided for @errNegativeMeasure.
  ///
  /// In bn, this message translates to:
  /// **'ঋণাত্মক মাপ দেওয়া যাবে না।'**
  String get errNegativeMeasure;

  /// No description provided for @errPolygonEmpty.
  ///
  /// In bn, this message translates to:
  /// **'অনিয়মিত জমির ত্রিভুজগুলোর বাহুর মাপ দিন।'**
  String get errPolygonEmpty;

  /// No description provided for @errPartEmpty.
  ///
  /// In bn, this message translates to:
  /// **'অংশ {number}-এর {shape} এর মাপ দিন।'**
  String errPartEmpty(String number, String shape);

  /// No description provided for @errInputInvalid.
  ///
  /// In bn, this message translates to:
  /// **'ইনপুট সঠিক নয়।'**
  String get errInputInvalid;

  /// No description provided for @errCalcFailed.
  ///
  /// In bn, this message translates to:
  /// **'হিসাব করার সময় সমস্যা হয়েছে।'**
  String get errCalcFailed;

  /// No description provided for @calcTitle.
  ///
  /// In bn, this message translates to:
  /// **'জমির মাপ'**
  String get calcTitle;

  /// No description provided for @calcMethodTitle.
  ///
  /// In bn, this message translates to:
  /// **'পরিমাপের মাধ্যম'**
  String get calcMethodTitle;

  /// No description provided for @calcAddPart.
  ///
  /// In bn, this message translates to:
  /// **'আরেকটি অংশ যোগ করুন'**
  String get calcAddPart;

  /// No description provided for @calcCalculate.
  ///
  /// In bn, this message translates to:
  /// **'হিসাব করুন'**
  String get calcCalculate;

  /// No description provided for @calcAddField.
  ///
  /// In bn, this message translates to:
  /// **'আরেকটি মাপের ঘর যোগ করুন'**
  String get calcAddField;

  /// No description provided for @calcRemoveField.
  ///
  /// In bn, this message translates to:
  /// **'এই মাপের ঘরটি মুছুন'**
  String get calcRemoveField;

  /// No description provided for @calcPickShape.
  ///
  /// In bn, this message translates to:
  /// **'জমির আকৃতি নির্বাচন করুন'**
  String get calcPickShape;

  /// No description provided for @calcPartTitle.
  ///
  /// In bn, this message translates to:
  /// **'জমির অংশ {number}'**
  String calcPartTitle(String number);

  /// No description provided for @calcRemovePart.
  ///
  /// In bn, this message translates to:
  /// **'অংশ মুছে দিন'**
  String get calcRemovePart;

  /// No description provided for @calcResetTooltip.
  ///
  /// In bn, this message translates to:
  /// **'সব মুছে নতুন করে শুরু করুন'**
  String get calcResetTooltip;

  /// No description provided for @calcPolygonHelp.
  ///
  /// In bn, this message translates to:
  /// **'অনিয়মিত জমিতে কর্ণ টেনে জমিকে ত্রিভুজে ভাগ করুন। প্রতিটি ত্রিভুজের ৩টি বাহুর মাপ দিন।'**
  String get calcPolygonHelp;

  /// No description provided for @calcAddTriangle.
  ///
  /// In bn, this message translates to:
  /// **'আরেকটি ত্রিভুজ যোগ করুন'**
  String get calcAddTriangle;

  /// No description provided for @calcRemoveTriangle.
  ///
  /// In bn, this message translates to:
  /// **'ত্রিভুজ {number} বাদ দিন'**
  String calcRemoveTriangle(String number);

  /// No description provided for @modeLengthWidth.
  ///
  /// In bn, this message translates to:
  /// **'দৈর্ঘ্য × প্রস্থ'**
  String get modeLengthWidth;

  /// No description provided for @modeFourSides.
  ///
  /// In bn, this message translates to:
  /// **'৪ বাহু + কর্ণ'**
  String get modeFourSides;

  /// No description provided for @modeCalcType.
  ///
  /// In bn, this message translates to:
  /// **'হিসাবের ধরন'**
  String get modeCalcType;

  /// No description provided for @modeBaseHeight.
  ///
  /// In bn, this message translates to:
  /// **'ভূমি + উচ্চতা'**
  String get modeBaseHeight;

  /// No description provided for @modeThreeSides.
  ///
  /// In bn, this message translates to:
  /// **'৩ বাহু'**
  String get modeThreeSides;

  /// No description provided for @resultTitle.
  ///
  /// In bn, this message translates to:
  /// **'হিসাবের ফলাফল'**
  String get resultTitle;

  /// No description provided for @resultMethod.
  ///
  /// In bn, this message translates to:
  /// **'পরিমাপের মাধ্যম: {method}'**
  String resultMethod(String method);

  /// No description provided for @resultPart.
  ///
  /// In bn, this message translates to:
  /// **'অংশ {number} · {shape}'**
  String resultPart(String number, String shape);

  /// No description provided for @squareFeetAmount.
  ///
  /// In bn, this message translates to:
  /// **'{value} বর্গফুট'**
  String squareFeetAmount(String value);

  /// No description provided for @resultTriangle.
  ///
  /// In bn, this message translates to:
  /// **'ত্রিভুজ {number}: {value} বর্গফুট'**
  String resultTriangle(String number, String value);

  /// No description provided for @summaryTitle.
  ///
  /// In bn, this message translates to:
  /// **'ফলাফল'**
  String get summaryTitle;

  /// No description provided for @summaryTotalSquareFeet.
  ///
  /// In bn, this message translates to:
  /// **'মোট বর্গফুট'**
  String get summaryTotalSquareFeet;

  /// No description provided for @summaryBigha.
  ///
  /// In bn, this message translates to:
  /// **'বিঘা'**
  String get summaryBigha;

  /// No description provided for @summaryKatha.
  ///
  /// In bn, this message translates to:
  /// **'কাঠা'**
  String get summaryKatha;

  /// No description provided for @summaryShotok.
  ///
  /// In bn, this message translates to:
  /// **'শতক'**
  String get summaryShotok;

  /// No description provided for @bighaAmount.
  ///
  /// In bn, this message translates to:
  /// **'{value} বিঘা'**
  String bighaAmount(String value);

  /// No description provided for @kathaAmount.
  ///
  /// In bn, this message translates to:
  /// **'{value} কাঠা'**
  String kathaAmount(String value);

  /// No description provided for @summaryTotalLand.
  ///
  /// In bn, this message translates to:
  /// **'মোট জমি'**
  String get summaryTotalLand;

  /// No description provided for @plotLoadFailed.
  ///
  /// In bn, this message translates to:
  /// **'প্লট পড়া যায়নি।'**
  String get plotLoadFailed;

  /// No description provided for @plotDetailsTitle.
  ///
  /// In bn, this message translates to:
  /// **'প্লটের বিস্তারিত'**
  String get plotDetailsTitle;

  /// No description provided for @plotUpdated.
  ///
  /// In bn, this message translates to:
  /// **'প্লটের তথ্য আপডেট হয়েছে।'**
  String get plotUpdated;

  /// No description provided for @plotSectionAdmin.
  ///
  /// In bn, this message translates to:
  /// **'প্রশাসনিক অবস্থান'**
  String get plotSectionAdmin;

  /// No description provided for @plotSectionIdentity.
  ///
  /// In bn, this message translates to:
  /// **'প্লট পরিচিতি'**
  String get plotSectionIdentity;

  /// No description provided for @plotSectionMeasurement.
  ///
  /// In bn, this message translates to:
  /// **'পরিমাপের তথ্য'**
  String get plotSectionMeasurement;

  /// No description provided for @plotListNoMatch.
  ///
  /// In bn, this message translates to:
  /// **'কিছু পাওয়া যায়নি'**
  String get plotListNoMatch;

  /// No description provided for @plotListEmpty.
  ///
  /// In bn, this message translates to:
  /// **'কোনো প্লট রেকর্ড নেই'**
  String get plotListEmpty;

  /// No description provided for @plotListNoMatchHint.
  ///
  /// In bn, this message translates to:
  /// **'অন্য নম্বর বা নাম লিখুন, অথবা উপরের চিপ বদলে দেখুন।'**
  String get plotListNoMatchHint;

  /// No description provided for @plotListEmptyHint.
  ///
  /// In bn, this message translates to:
  /// **'দাগ নম্বর, মালিকের নাম ও জমির মাপ লিখে রাখলে পরে সহজেই খুঁজে পাবেন।'**
  String get plotListEmptyHint;

  /// No description provided for @plotDag.
  ///
  /// In bn, this message translates to:
  /// **'দাগ নং {number}'**
  String plotDag(String number);

  /// No description provided for @plotComplete.
  ///
  /// In bn, this message translates to:
  /// **'সম্পূর্ণ'**
  String get plotComplete;

  /// No description provided for @plotIncomplete.
  ///
  /// In bn, this message translates to:
  /// **'অসম্পূর্ণ'**
  String get plotIncomplete;

  /// No description provided for @plotKhatian.
  ///
  /// In bn, this message translates to:
  /// **'খতিয়ান {number}'**
  String plotKhatian(String number);

  /// No description provided for @plotNoAddress.
  ///
  /// In bn, this message translates to:
  /// **'ঠিকানা দেওয়া হয়নি'**
  String get plotNoAddress;

  /// No description provided for @plotNotGiven.
  ///
  /// In bn, this message translates to:
  /// **'দেওয়া হয়নি'**
  String get plotNotGiven;

  /// No description provided for @timeJustNow.
  ///
  /// In bn, this message translates to:
  /// **'এইমাত্র'**
  String get timeJustNow;

  /// No description provided for @timeMinutesAgo.
  ///
  /// In bn, this message translates to:
  /// **'{count, plural, other{{count} মিনিট আগে}}'**
  String timeMinutesAgo(int count);

  /// No description provided for @timeHoursAgo.
  ///
  /// In bn, this message translates to:
  /// **'{count, plural, other{{count} ঘণ্টা আগে}}'**
  String timeHoursAgo(int count);

  /// No description provided for @timeDaysAgo.
  ///
  /// In bn, this message translates to:
  /// **'{count, plural, other{{count} দিন আগে}}'**
  String timeDaysAgo(int count);

  /// No description provided for @mouzaLabel.
  ///
  /// In bn, this message translates to:
  /// **'মৌজা {name}'**
  String mouzaLabel(String name);

  /// No description provided for @infoDivision.
  ///
  /// In bn, this message translates to:
  /// **'বিভাগ'**
  String get infoDivision;

  /// No description provided for @infoDistrict.
  ///
  /// In bn, this message translates to:
  /// **'জেলা'**
  String get infoDistrict;

  /// No description provided for @infoUpazila.
  ///
  /// In bn, this message translates to:
  /// **'উপজেলা'**
  String get infoUpazila;

  /// No description provided for @infoUnion.
  ///
  /// In bn, this message translates to:
  /// **'ইউনিয়ন'**
  String get infoUnion;

  /// No description provided for @infoMouza.
  ///
  /// In bn, this message translates to:
  /// **'মৌজা / গ্রাম'**
  String get infoMouza;

  /// No description provided for @infoJl.
  ///
  /// In bn, this message translates to:
  /// **'জে এল নাম্বার'**
  String get infoJl;

  /// No description provided for @infoDag.
  ///
  /// In bn, this message translates to:
  /// **'দাগ নাম্বার'**
  String get infoDag;

  /// No description provided for @infoKhatian.
  ///
  /// In bn, this message translates to:
  /// **'খতিয়ান নাম্বার'**
  String get infoKhatian;

  /// No description provided for @infoOwner.
  ///
  /// In bn, this message translates to:
  /// **'মালিকের নাম'**
  String get infoOwner;

  /// No description provided for @plotResultMissing.
  ///
  /// In bn, this message translates to:
  /// **'হিসাবের ফলাফল পাওয়া যায়নি।'**
  String get plotResultMissing;

  /// No description provided for @valSelectDivision.
  ///
  /// In bn, this message translates to:
  /// **'বিভাগ নির্বাচন করুন।'**
  String get valSelectDivision;

  /// No description provided for @valSelectDistrict.
  ///
  /// In bn, this message translates to:
  /// **'জেলা নির্বাচন করুন।'**
  String get valSelectDistrict;

  /// No description provided for @valSelectUpazila.
  ///
  /// In bn, this message translates to:
  /// **'উপজেলা নির্বাচন করুন।'**
  String get valSelectUpazila;

  /// No description provided for @valSelectUnion.
  ///
  /// In bn, this message translates to:
  /// **'ইউনিয়ন নির্বাচন করুন।'**
  String get valSelectUnion;

  /// No description provided for @valCalculateFirst.
  ///
  /// In bn, this message translates to:
  /// **'প্রথমে ক্যালকুলেটর দিয়ে জমির পরিমাপ করুন।'**
  String get valCalculateFirst;

  /// No description provided for @valMethodMissing.
  ///
  /// In bn, this message translates to:
  /// **'পরিমাপের মাধ্যম পাওয়া যায়নি।'**
  String get valMethodMissing;

  /// No description provided for @plotSavedUpdated.
  ///
  /// In bn, this message translates to:
  /// **'প্লটের তথ্য সফলভাবে আপডেট করা হয়েছে।'**
  String get plotSavedUpdated;

  /// No description provided for @plotSavedNew.
  ///
  /// In bn, this message translates to:
  /// **'প্লট সফলভাবে সংরক্ষণ করা হয়েছে।'**
  String get plotSavedNew;

  /// No description provided for @plotUpdateFailed.
  ///
  /// In bn, this message translates to:
  /// **'প্লট আপডেট করা যায়নি।'**
  String get plotUpdateFailed;

  /// No description provided for @plotSaveFailed.
  ///
  /// In bn, this message translates to:
  /// **'প্লট সংরক্ষণ করা যায়নি।'**
  String get plotSaveFailed;

  /// No description provided for @plotEditTitle.
  ///
  /// In bn, this message translates to:
  /// **'প্লট সম্পাদনা করুন'**
  String get plotEditTitle;

  /// No description provided for @plotNewTitle.
  ///
  /// In bn, this message translates to:
  /// **'নতুন প্লট যোগ করুন'**
  String get plotNewTitle;

  /// No description provided for @plotLocationLoadFailed.
  ///
  /// In bn, this message translates to:
  /// **'প্রশাসনিক তথ্য লোড করা যায়নি।'**
  String get plotLocationLoadFailed;

  /// No description provided for @hintDag.
  ///
  /// In bn, this message translates to:
  /// **'দাগ নং *'**
  String get hintDag;

  /// No description provided for @hintKhatian.
  ///
  /// In bn, this message translates to:
  /// **'খতিয়ান'**
  String get hintKhatian;

  /// No description provided for @formMeasureTitle.
  ///
  /// In bn, this message translates to:
  /// **'জমির পরিমাপ'**
  String get formMeasureTitle;

  /// No description provided for @formAddViaCalculator.
  ///
  /// In bn, this message translates to:
  /// **'ক্যালকুলেটর দিয়ে যুক্ত করুন'**
  String get formAddViaCalculator;

  /// No description provided for @formMeasureResult.
  ///
  /// In bn, this message translates to:
  /// **'পরিমাপের ফলাফল'**
  String get formMeasureResult;

  /// No description provided for @formChange.
  ///
  /// In bn, this message translates to:
  /// **'পরিবর্তন'**
  String get formChange;

  /// No description provided for @formMethod.
  ///
  /// In bn, this message translates to:
  /// **'পদ্ধতি: {method}'**
  String formMethod(String method);

  /// No description provided for @hintMouza.
  ///
  /// In bn, this message translates to:
  /// **'মৌজা / গ্রাম (লিখুন বা তালিকা থেকে বাছুন)'**
  String get hintMouza;

  /// No description provided for @helperUnionFirst.
  ///
  /// In bn, this message translates to:
  /// **'আগে ইউনিয়ন বেছে নিন'**
  String get helperUnionFirst;

  /// No description provided for @jlLabel.
  ///
  /// In bn, this message translates to:
  /// **'জে.এল. {number}'**
  String jlLabel(String number);

  /// No description provided for @hintJlNo.
  ///
  /// In bn, this message translates to:
  /// **'জে এল নং'**
  String get hintJlNo;

  /// No description provided for @saveChanges.
  ///
  /// In bn, this message translates to:
  /// **'পরিবর্তন সংরক্ষণ করুন'**
  String get saveChanges;

  /// No description provided for @savePlot.
  ///
  /// In bn, this message translates to:
  /// **'প্লট সংরক্ষণ করুন'**
  String get savePlot;

  /// No description provided for @searchHintAll.
  ///
  /// In bn, this message translates to:
  /// **'দাগ, খতিয়ান, মৌজা বা মালিক'**
  String get searchHintAll;

  /// No description provided for @searchHintDag.
  ///
  /// In bn, this message translates to:
  /// **'দাগ নম্বর লিখুন'**
  String get searchHintDag;

  /// No description provided for @searchHintKhatian.
  ///
  /// In bn, this message translates to:
  /// **'খতিয়ান নম্বর লিখুন'**
  String get searchHintKhatian;

  /// No description provided for @searchHintJl.
  ///
  /// In bn, this message translates to:
  /// **'জে.এল. নম্বর লিখুন'**
  String get searchHintJl;

  /// No description provided for @searchHintMouza.
  ///
  /// In bn, this message translates to:
  /// **'মৌজার নাম লিখুন'**
  String get searchHintMouza;

  /// No description provided for @searchHintOwner.
  ///
  /// In bn, this message translates to:
  /// **'মালিকের নাম লিখুন'**
  String get searchHintOwner;

  /// No description provided for @scopeDag.
  ///
  /// In bn, this message translates to:
  /// **'দাগ'**
  String get scopeDag;

  /// No description provided for @scopeKhatian.
  ///
  /// In bn, this message translates to:
  /// **'খতিয়ান'**
  String get scopeKhatian;

  /// No description provided for @scopeJl.
  ///
  /// In bn, this message translates to:
  /// **'জে.এল.'**
  String get scopeJl;

  /// No description provided for @scopeMouza.
  ///
  /// In bn, this message translates to:
  /// **'মৌজা'**
  String get scopeMouza;

  /// No description provided for @scopeOwner.
  ///
  /// In bn, this message translates to:
  /// **'মালিক'**
  String get scopeOwner;

  /// No description provided for @plotNoMeasurement.
  ///
  /// In bn, this message translates to:
  /// **'কোনো পরিমাপের তথ্য নেই'**
  String get plotNoMeasurement;

  /// No description provided for @plotMeasureMethod.
  ///
  /// In bn, this message translates to:
  /// **'মাপের পদ্ধতি: {method}'**
  String plotMeasureMethod(String method);

  /// No description provided for @plotPartTitle.
  ///
  /// In bn, this message translates to:
  /// **'অংশ {number} • {shape}'**
  String plotPartTitle(String number, String shape);

  /// No description provided for @plotLegacyTitle.
  ///
  /// In bn, this message translates to:
  /// **'মাপ'**
  String get plotLegacyTitle;

  /// No description provided for @triangleHeading.
  ///
  /// In bn, this message translates to:
  /// **'ত্রিভুজ {number}'**
  String triangleHeading(String number);

  /// No description provided for @aboutTitle.
  ///
  /// In bn, this message translates to:
  /// **'অ্যাপ সম্পর্কে'**
  String get aboutTitle;

  /// No description provided for @aboutAppSummary.
  ///
  /// In bn, this message translates to:
  /// **'ডিজিটাল আমিন জমির মাপ থেকে ক্ষেত্রফল হিসাব করে, এক জমির একক অন্য এককে বদলে দেয় এবং আপনার প্লটের তথ্য ফোনে জমা রাখে।'**
  String get aboutAppSummary;

  /// No description provided for @aboutNoticeTitle.
  ///
  /// In bn, this message translates to:
  /// **'গুরুত্বপূর্ণ সতর্কতা'**
  String get aboutNoticeTitle;

  /// No description provided for @aboutNoticeBody.
  ///
  /// In bn, this message translates to:
  /// **'এই অ্যাপের হিসাব শুধু আনুমানিক ধারণার জন্য। সরকারি ভূমি অফিসের রেকর্ডই চূড়ান্ত। জমি কেনাবেচা, দলিল বা মামলার আগে ভূমি অফিস বা অভিজ্ঞ আমিনের সাথে মিলিয়ে নিন।'**
  String get aboutNoticeBody;

  /// No description provided for @aboutRulesTitle.
  ///
  /// In bn, this message translates to:
  /// **'হিসাবের নিয়ম'**
  String get aboutRulesTitle;

  /// No description provided for @aboutRulesBody.
  ///
  /// In bn, this message translates to:
  /// **'ক্ষেত্রফল ও এককের মান বাংলাদেশ সরকারের ভূমি মন্ত্রণালয়ের (minland.gov.bd) প্রকাশিত নিয়ম অনুযায়ী ধরা হয়েছে। ত্রিভুজের তিন বাহু দেওয়া থাকলে হেরনের সূত্রে ক্ষেত্রফল বের হয়।'**
  String get aboutRulesBody;

  /// No description provided for @aboutVariantsTitle.
  ///
  /// In bn, this message translates to:
  /// **'বিঘা ও কানির মান'**
  String get aboutVariantsTitle;

  /// No description provided for @aboutVariantsBody.
  ///
  /// In bn, this message translates to:
  /// **'এলাকাভেদে বিঘা ও কানির মান আলাদা হয়। সেটিংসে আপনার এলাকার মান বেছে নিন, হিসাব সেই মানে হবে।'**
  String get aboutVariantsBody;

  /// No description provided for @aboutPrivacyTitle.
  ///
  /// In bn, this message translates to:
  /// **'আপনার তথ্য'**
  String get aboutPrivacyTitle;

  /// No description provided for @aboutPrivacyBody.
  ///
  /// In bn, this message translates to:
  /// **'প্লট, ইতিহাস ও পছন্দ শুধু আপনার ফোনে জমা থাকে। অ্যাপ ইন্টারনেটে কিছু পাঠায় না, আর কোনো অ্যাকাউন্টও লাগে না।'**
  String get aboutPrivacyBody;

  /// No description provided for @shareButton.
  ///
  /// In bn, this message translates to:
  /// **'শেয়ার করুন'**
  String get shareButton;

  /// No description provided for @shareFailed.
  ///
  /// In bn, this message translates to:
  /// **'শেয়ার করা যায়নি। আবার চেষ্টা করুন।'**
  String get shareFailed;

  /// No description provided for @shareDisclaimer.
  ///
  /// In bn, this message translates to:
  /// **'আনুমানিক হিসাব। সরকারি ভূমি অফিসের রেকর্ডই চূড়ান্ত।'**
  String get shareDisclaimer;

  /// No description provided for @backupTitle.
  ///
  /// In bn, this message translates to:
  /// **'ব্যাকআপ ও রিস্টোর'**
  String get backupTitle;

  /// No description provided for @backupIntro.
  ///
  /// In bn, this message translates to:
  /// **'আপনার সব প্লট ও হিসাবের ইতিহাস একটি ফাইলে রেখে দিন। ফোন বদলালে বা অ্যাপ মুছে ফেললে ওই ফাইল থেকে সব ফিরিয়ে আনতে পারবেন।'**
  String get backupIntro;

  /// No description provided for @backupCounts.
  ///
  /// In bn, this message translates to:
  /// **'এই ফোনে {plots} টি প্লট ও {history} টি হিসাব আছে।'**
  String backupCounts(String plots, String history);

  /// No description provided for @backupCreateTitle.
  ///
  /// In bn, this message translates to:
  /// **'ব্যাকআপ ফাইল বানান'**
  String get backupCreateTitle;

  /// No description provided for @backupCreateHint.
  ///
  /// In bn, this message translates to:
  /// **'ফাইলটা হোয়াটসঅ্যাপ, ইমেইল বা গুগল ড্রাইভে পাঠিয়ে নিরাপদে রাখুন।'**
  String get backupCreateHint;

  /// No description provided for @backupCreateButton.
  ///
  /// In bn, this message translates to:
  /// **'ব্যাকআপ বানিয়ে পাঠান'**
  String get backupCreateButton;

  /// No description provided for @backupRestoreTitle.
  ///
  /// In bn, this message translates to:
  /// **'ব্যাকআপ থেকে ফিরিয়ে আনুন'**
  String get backupRestoreTitle;

  /// No description provided for @backupRestoreHint.
  ///
  /// In bn, this message translates to:
  /// **'ব্যাকআপ ফাইল বেছে নিন। এখনকার কিছু মুছবে না। ফাইলের তথ্য যোগ হবে, আর একই প্লট বা হিসাব থাকলে ফাইলের তথ্যটাই বসবে।'**
  String get backupRestoreHint;

  /// No description provided for @backupRestoreButton.
  ///
  /// In bn, this message translates to:
  /// **'ফাইল বেছে ফিরিয়ে আনুন'**
  String get backupRestoreButton;

  /// No description provided for @backupBusy.
  ///
  /// In bn, this message translates to:
  /// **'অপেক্ষা করুন…'**
  String get backupBusy;

  /// No description provided for @backupShareText.
  ///
  /// In bn, this message translates to:
  /// **'ডিজিটাল আমিন ব্যাকআপ'**
  String get backupShareText;

  /// No description provided for @backupCreated.
  ///
  /// In bn, this message translates to:
  /// **'ব্যাকআপ ফাইল তৈরি হয়েছে ({plots} টি প্লট, {history} টি হিসাব)। ফাইলটা নিরাপদ জায়গায় রাখুন।'**
  String backupCreated(String plots, String history);

  /// No description provided for @backupEmpty.
  ///
  /// In bn, this message translates to:
  /// **'ব্যাকআপ করার মতো কিছু নেই। আগে একটি প্লট বা হিসাব সেভ করুন।'**
  String get backupEmpty;

  /// No description provided for @backupFailed.
  ///
  /// In bn, this message translates to:
  /// **'ব্যাকআপ বানানো যায়নি। আবার চেষ্টা করুন।'**
  String get backupFailed;

  /// No description provided for @restoreDone.
  ///
  /// In bn, this message translates to:
  /// **'ফিরিয়ে আনা হয়েছে: {plots} টি প্লট ও {history} টি হিসাব।'**
  String restoreDone(String plots, String history);

  /// No description provided for @restoreSkipped.
  ///
  /// In bn, this message translates to:
  /// **'{count} টি রেকর্ড পড়া যায়নি, তাই বাদ দেওয়া হয়েছে।'**
  String restoreSkipped(String count);

  /// No description provided for @restoreNothing.
  ///
  /// In bn, this message translates to:
  /// **'ফাইলে কোনো প্লট বা হিসাব নেই।'**
  String get restoreNothing;

  /// No description provided for @restoreNotBackup.
  ///
  /// In bn, this message translates to:
  /// **'এটা ডিজিটাল আমিনের ব্যাকআপ ফাইল নয়।'**
  String get restoreNotBackup;

  /// No description provided for @restoreTooNew.
  ///
  /// In bn, this message translates to:
  /// **'ফাইলটা অ্যাপের নতুন সংস্করণের। আগে অ্যাপ আপডেট করুন।'**
  String get restoreTooNew;

  /// No description provided for @restoreCorrupt.
  ///
  /// In bn, this message translates to:
  /// **'ফাইলটা নষ্ট বা অসম্পূর্ণ। কিছুই ফিরিয়ে আনা হয়নি।'**
  String get restoreCorrupt;

  /// No description provided for @restoreFailed.
  ///
  /// In bn, this message translates to:
  /// **'ফিরিয়ে আনা যায়নি। আবার চেষ্টা করুন।'**
  String get restoreFailed;

  /// No description provided for @plotDelete.
  ///
  /// In bn, this message translates to:
  /// **'প্লট মুছুন'**
  String get plotDelete;

  /// No description provided for @plotDeleted.
  ///
  /// In bn, this message translates to:
  /// **'প্লট মুছে ফেলা হয়েছে।'**
  String get plotDeleted;

  /// No description provided for @plotUndo.
  ///
  /// In bn, this message translates to:
  /// **'ফিরিয়ে আনুন'**
  String get plotUndo;

  /// No description provided for @plotDeleteFailed.
  ///
  /// In bn, this message translates to:
  /// **'প্লট মোছা যায়নি। আবার চেষ্টা করুন।'**
  String get plotDeleteFailed;

  /// No description provided for @backupTextTitle.
  ///
  /// In bn, this message translates to:
  /// **'লেখা কপি-পেস্ট করে'**
  String get backupTextTitle;

  /// No description provided for @backupTextHint.
  ///
  /// In bn, this message translates to:
  /// **'ফাইল বাছতে সমস্যা হলে এটা ব্যবহার করুন। ব্যাকআপের লেখা কপি করে হোয়াটসঅ্যাপ বা নোটে নিজেকে পাঠিয়ে রাখুন। দরকারের সময় সেই লেখা কপি করে এখানে ফিরিয়ে আনুন।'**
  String get backupTextHint;

  /// No description provided for @backupCopyButton.
  ///
  /// In bn, this message translates to:
  /// **'ব্যাকআপের লেখা কপি করুন'**
  String get backupCopyButton;

  /// No description provided for @backupPasteButton.
  ///
  /// In bn, this message translates to:
  /// **'কপি করা লেখা থেকে ফিরিয়ে আনুন'**
  String get backupPasteButton;

  /// No description provided for @backupCopied.
  ///
  /// In bn, this message translates to:
  /// **'ব্যাকআপের লেখা কপি হয়েছে ({plots} টি প্লট, {history} টি হিসাব)। এবার হোয়াটসঅ্যাপ বা নোটে পেস্ট করে রাখুন।'**
  String backupCopied(String plots, String history);

  /// No description provided for @restoreClipboardEmpty.
  ///
  /// In bn, this message translates to:
  /// **'কপি করা কোনো লেখা পাওয়া যায়নি। আগে ব্যাকআপের লেখা কপি করুন।'**
  String get restoreClipboardEmpty;

  /// No description provided for @incomingBackupTitle.
  ///
  /// In bn, this message translates to:
  /// **'ব্যাকআপ ফাইল পাওয়া গেছে'**
  String get incomingBackupTitle;

  /// No description provided for @incomingBackupBody.
  ///
  /// In bn, this message translates to:
  /// **'এই ফাইলে {plots} টি প্লট ও {history} টি হিসাব আছে। ফিরিয়ে আনবেন? এখনকার কিছু মুছবে না।'**
  String incomingBackupBody(String plots, String history);

  /// No description provided for @incomingBackupYes.
  ///
  /// In bn, this message translates to:
  /// **'ফিরিয়ে আনুন'**
  String get incomingBackupYes;

  /// No description provided for @incomingBackupNo.
  ///
  /// In bn, this message translates to:
  /// **'এখন না'**
  String get incomingBackupNo;

  /// No description provided for @backupMenu.
  ///
  /// In bn, this message translates to:
  /// **'ব্যাকআপ'**
  String get backupMenu;

  /// No description provided for @restoreMenu.
  ///
  /// In bn, this message translates to:
  /// **'রিস্টোর'**
  String get restoreMenu;

  /// No description provided for @backupChooseTitle.
  ///
  /// In bn, this message translates to:
  /// **'কোথায় ব্যাকআপ রাখবেন?'**
  String get backupChooseTitle;

  /// No description provided for @backupToDevice.
  ///
  /// In bn, this message translates to:
  /// **'ফোনের ডাউনলোড ফোল্ডারে সেভ করুন'**
  String get backupToDevice;

  /// No description provided for @backupToShare.
  ///
  /// In bn, this message translates to:
  /// **'হোয়াটসঅ্যাপ, ইমেইল বা ড্রাইভে পাঠান'**
  String get backupToShare;

  /// No description provided for @backupSavedToDevice.
  ///
  /// In bn, this message translates to:
  /// **'ব্যাকআপ সেভ হয়েছে: {path} ({plots} টি প্লট, {history} টি হিসাব)।'**
  String backupSavedToDevice(String path, String plots, String history);

  /// No description provided for @plotDeleteConfirmTitle.
  ///
  /// In bn, this message translates to:
  /// **'প্লটটি মুছবেন?'**
  String get plotDeleteConfirmTitle;

  /// No description provided for @plotDeleteConfirmBody.
  ///
  /// In bn, this message translates to:
  /// **'এই প্লটের সব তথ্য মুছে যাবে। ভুল হলে মোছার পরে কয়েক সেকেন্ডের মধ্যে \"ফিরিয়ে আনুন\" চাপতে পারবেন।'**
  String get plotDeleteConfirmBody;

  /// No description provided for @plotDeleteYes.
  ///
  /// In bn, this message translates to:
  /// **'হ্যাঁ, মুছুন'**
  String get plotDeleteYes;

  /// No description provided for @plotDeleteNo.
  ///
  /// In bn, this message translates to:
  /// **'না, থাক'**
  String get plotDeleteNo;

  /// No description provided for @calcModeNormal.
  ///
  /// In bn, this message translates to:
  /// **'সাধারণ হিসাব'**
  String get calcModeNormal;

  /// No description provided for @calcModeFill.
  ///
  /// In bn, this message translates to:
  /// **'মোট জমি থেকে মাপ'**
  String get calcModeFill;

  /// No description provided for @calcTargetTitle.
  ///
  /// In bn, this message translates to:
  /// **'মোট জমির পরিমাণ'**
  String get calcTargetTitle;

  /// No description provided for @calcTargetHelp.
  ///
  /// In bn, this message translates to:
  /// **'মোট জমি লিখুন, তারপর নিচে যেকোনো এক পাশের মাপ দিন। বাকি মাপ নিজে বের হয়ে ঘরে বসবে। চাইলে সেই ঘরের মাপ নিজে বদলাতে পারবেন।'**
  String get calcTargetHelp;

  /// No description provided for @calcTargetShapes.
  ///
  /// In bn, this message translates to:
  /// **'আয়তক্ষেত্র, বর্গ, বৃত্ত, ত্রিভুজ (ভূমি ও উচ্চতা) আর ট্রাপিজিয়ামে কাজ করে।'**
  String get calcTargetShapes;

  /// No description provided for @historyDetailsTitle.
  ///
  /// In bn, this message translates to:
  /// **'হিসাবের বিস্তারিত'**
  String get historyDetailsTitle;

  /// No description provided for @historyDelete.
  ///
  /// In bn, this message translates to:
  /// **'হিসাব মুছুন'**
  String get historyDelete;

  /// No description provided for @historyDeleteConfirmTitle.
  ///
  /// In bn, this message translates to:
  /// **'হিসাবটি মুছবেন?'**
  String get historyDeleteConfirmTitle;

  /// No description provided for @historyDeleteConfirmBody.
  ///
  /// In bn, this message translates to:
  /// **'এই হিসাব ইতিহাস থেকে মুছে যাবে। এর সাথে যুক্ত প্লট থাকলে সেটা মুছবে না। ভুল হলে মোছার পরে কয়েক সেকেন্ডের মধ্যে \"ফিরিয়ে আনুন\" চাপতে পারবেন।'**
  String get historyDeleteConfirmBody;

  /// No description provided for @historyDeleted.
  ///
  /// In bn, this message translates to:
  /// **'হিসাব মুছে ফেলা হয়েছে।'**
  String get historyDeleted;

  /// No description provided for @historyDeleteFailed.
  ///
  /// In bn, this message translates to:
  /// **'হিসাব মোছা যায়নি। আবার চেষ্টা করুন।'**
  String get historyDeleteFailed;

  /// No description provided for @onboardingTitle1.
  ///
  /// In bn, this message translates to:
  /// **'মাপ দিয়ে জমির পরিমাণ জানুন'**
  String get onboardingTitle1;

  /// No description provided for @onboardingBody1.
  ///
  /// In bn, this message translates to:
  /// **'দৈর্ঘ্য আর প্রস্থ লিখলেই বিঘা, কাঠা, শতক ও বর্গফুটে জমির পরিমাণ পাবেন। ফুট, গুনিয়া বা নল, যে পদ্ধতিতে মাপেন সেটাই বেছে নিন।'**
  String get onboardingBody1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In bn, this message translates to:
  /// **'মোট জমি জানা থাকলে বাকি মাপ অ্যাপ বলে দেবে'**
  String get onboardingTitle2;

  /// No description provided for @onboardingBody2.
  ///
  /// In bn, this message translates to:
  /// **'যেমন জমি ৫ শতক, দৈর্ঘ্য ৬৮ ফুট, কিন্তু প্রস্থ জানা নেই। হিসাব পাতার উপরে \"মোট জমি থেকে মাপ\" বেছে মোট জমি ও এক পাশের মাপ লিখুন। প্রস্থ অ্যাপ বের করে দেবে।'**
  String get onboardingBody2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In bn, this message translates to:
  /// **'প্লটের হিসাব সেভ করে রাখুন'**
  String get onboardingTitle3;

  /// No description provided for @onboardingBody3.
  ///
  /// In bn, this message translates to:
  /// **'দাগ নম্বর, মালিকের নাম ও মাপসহ প্লট সেভ করুন। পরে সব প্লট এক জায়গায় খুঁজে পাবেন, আর হিসাব বন্ধুদের হোয়াটসঅ্যাপে পাঠাতে পারবেন।'**
  String get onboardingBody3;

  /// No description provided for @onboardingTitle4.
  ///
  /// In bn, this message translates to:
  /// **'ব্যাকআপ রাখুন, তথ্য হারাবে না'**
  String get onboardingTitle4;

  /// No description provided for @onboardingBody4.
  ///
  /// In bn, this message translates to:
  /// **'ফোন বদলালে বা অ্যাপ মুছলে তথ্য চলে যায়। \"আরও\" পাতা থেকে ব্যাকআপ করে ফোনের ডাউনলোড ফোল্ডারে, হোয়াটসঅ্যাপে বা ইমেইলে রেখে দিন।'**
  String get onboardingBody4;

  /// No description provided for @onboardingSkip.
  ///
  /// In bn, this message translates to:
  /// **'বাদ দিন'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In bn, this message translates to:
  /// **'পরের ধাপ'**
  String get onboardingNext;

  /// No description provided for @onboardingBack.
  ///
  /// In bn, this message translates to:
  /// **'আগের ধাপ'**
  String get onboardingBack;

  /// No description provided for @onboardingStart.
  ///
  /// In bn, this message translates to:
  /// **'শুরু করুন'**
  String get onboardingStart;

  /// No description provided for @onboardingDone.
  ///
  /// In bn, this message translates to:
  /// **'বুঝেছি'**
  String get onboardingDone;

  /// No description provided for @onboardingMenu.
  ///
  /// In bn, this message translates to:
  /// **'ব্যবহারের নিয়ম'**
  String get onboardingMenu;

  /// No description provided for @onboardingPageOf.
  ///
  /// In bn, this message translates to:
  /// **'ধাপ {current} / {total}'**
  String onboardingPageOf(String current, String total);

  /// No description provided for @historyEmptyHint.
  ///
  /// In bn, this message translates to:
  /// **'হিসাব পাতায় জমির মাপ দিয়ে হিসাব করলে ফলাফল এখানে জমা হবে।'**
  String get historyEmptyHint;

  /// No description provided for @plotAddFirst.
  ///
  /// In bn, this message translates to:
  /// **'প্রথম প্লট যুক্ত করুন'**
  String get plotAddFirst;

  /// No description provided for @calcTargetHelpShow.
  ///
  /// In bn, this message translates to:
  /// **'নির্দেশনা দেখুন'**
  String get calcTargetHelpShow;

  /// No description provided for @calcTargetHelpHide.
  ///
  /// In bn, this message translates to:
  /// **'নির্দেশনা লুকান'**
  String get calcTargetHelpHide;

  /// No description provided for @calcFillTooLarge.
  ///
  /// In bn, this message translates to:
  /// **'এই বাহুগুলো দিয়ে সর্বোচ্চ {max} {unit} হয়, কিন্তু এই অংশের জমি {target} {unit} (পার্থক্য প্রায় {diff} বর্গফুট)। সবচেয়ে কাছের কর্ণ বসানো হয়েছে। কর্ণের ঘরটি অ্যাপ নিজে ভরেছে, ওটা নিজে বদলাবেন না। কোনো বাহুর মাপ একটু বাড়ান অথবা জমি কমান।'**
  String calcFillTooLarge(String max, String unit, String target, String diff);

  /// No description provided for @calcFillNoFit.
  ///
  /// In bn, this message translates to:
  /// **'এই মাপগুলো দিয়ে মোট জমির সাথে মেলানো যাচ্ছে না। মাপ বা মোট জমি আরেকবার দেখে নিন।'**
  String get calcFillNoFit;

  /// No description provided for @calcFillTooSmall.
  ///
  /// In bn, this message translates to:
  /// **'এই বাহুগুলো দিয়ে কমপক্ষে {min} {unit} জমি হয়, কিন্তু মোট জমি তার চেয়ে কম। কোনো বাহুর মাপ একটু কমান অথবা মোট জমি বাড়ান।'**
  String calcFillTooSmall(String min, String unit);

  /// No description provided for @calcFillSkewed.
  ///
  /// In bn, this message translates to:
  /// **'এই বাহুগুলো দিয়ে সর্বোচ্চ {max} {unit} হতে পারে, কিন্তু এই অংশের জমি {target} {unit} (পার্থক্য প্রায় {diff} বর্গফুট)। কর্ণ বসানো হয়েছে, তাই আকার একটু বাঁকা ধরা হয়েছে। কর্ণের ঘরটি অ্যাপ নিজে ভরেছে, ওটা নিজে বদলাবেন না। বাহুর মাপ আরেকবার দেখে নিন।'**
  String calcFillSkewed(String max, String unit, String target, String diff);

  /// No description provided for @errorScreenTitle.
  ///
  /// In bn, this message translates to:
  /// **'কিছু একটা সমস্যা হয়েছে'**
  String get errorScreenTitle;

  /// No description provided for @errorScreenHint.
  ///
  /// In bn, this message translates to:
  /// **'এই অংশটি দেখানো যায়নি। আগের পাতায় ফিরে আবার চেষ্টা করুন। আপনার সংরক্ষিত তথ্য মুছে যায়নি।'**
  String get errorScreenHint;

  /// No description provided for @plotDagMissing.
  ///
  /// In bn, this message translates to:
  /// **'দাগ নম্বর নেই'**
  String get plotDagMissing;

  /// No description provided for @valDag.
  ///
  /// In bn, this message translates to:
  /// **'দাগ নম্বর অবশ্যই দিতে হবে।'**
  String get valDag;

  /// No description provided for @aminProfileMenu.
  ///
  /// In bn, this message translates to:
  /// **'আমিনের তথ্য'**
  String get aminProfileMenu;

  /// No description provided for @aminProfileTitle.
  ///
  /// In bn, this message translates to:
  /// **'আমিনের তথ্য'**
  String get aminProfileTitle;

  /// No description provided for @aminProfileHint.
  ///
  /// In bn, this message translates to:
  /// **'এই তথ্য রিপোর্টে \"প্রস্তুতকারক\" হিসেবে ছাপা হবে। * চিহ্নিত ঘরগুলো লিখতে হবে, বাকিগুলো ইচ্ছামতো।'**
  String get aminProfileHint;

  /// No description provided for @aminName.
  ///
  /// In bn, this message translates to:
  /// **'আমিনের নাম'**
  String get aminName;

  /// No description provided for @aminFatherName.
  ///
  /// In bn, this message translates to:
  /// **'পিতার নাম'**
  String get aminFatherName;

  /// No description provided for @aminMobile.
  ///
  /// In bn, this message translates to:
  /// **'মোবাইল নম্বর'**
  String get aminMobile;

  /// No description provided for @aminOffice.
  ///
  /// In bn, this message translates to:
  /// **'অফিস বা প্রতিষ্ঠানের নাম'**
  String get aminOffice;

  /// No description provided for @aminAddress.
  ///
  /// In bn, this message translates to:
  /// **'ঠিকানা'**
  String get aminAddress;

  /// No description provided for @aminLicenseNumber.
  ///
  /// In bn, this message translates to:
  /// **'লাইসেন্স / নিবন্ধন নম্বর'**
  String get aminLicenseNumber;

  /// No description provided for @aminLicenseAuthority.
  ///
  /// In bn, this message translates to:
  /// **'লাইসেন্স প্রদানকারী কর্তৃপক্ষ'**
  String get aminLicenseAuthority;

  /// No description provided for @aminNameRequired.
  ///
  /// In bn, this message translates to:
  /// **'নাম লিখুন।'**
  String get aminNameRequired;

  /// No description provided for @aminMobileInvalid.
  ///
  /// In bn, this message translates to:
  /// **'মোবাইল নম্বর ১১ অঙ্কের হতে হবে (যেমন ০১৭১২৩৪৫৬৭৮)।'**
  String get aminMobileInvalid;

  /// No description provided for @aminSaved.
  ///
  /// In bn, this message translates to:
  /// **'আমিনের তথ্য সংরক্ষণ হয়েছে।'**
  String get aminSaved;

  /// No description provided for @reportTitle.
  ///
  /// In bn, this message translates to:
  /// **'জমির তথ্য প্রতিবেদন'**
  String get reportTitle;

  /// No description provided for @reportPreparedBy.
  ///
  /// In bn, this message translates to:
  /// **'প্রস্তুতকারক (আমিন)'**
  String get reportPreparedBy;

  /// No description provided for @reportGeneratedOn.
  ///
  /// In bn, this message translates to:
  /// **'তৈরির তারিখ: {date}'**
  String reportGeneratedOn(String date);

  /// No description provided for @plotPdfShareText.
  ///
  /// In bn, this message translates to:
  /// **'দাগ নং {dag}-এর জমির প্রতিবেদন (ডিজিটাল আমিন)'**
  String plotPdfShareText(String dag);

  /// No description provided for @plotPdfFailed.
  ///
  /// In bn, this message translates to:
  /// **'PDF বানানো যায়নি। আবার চেষ্টা করুন।'**
  String get plotPdfFailed;

  /// No description provided for @aminMissingTitle.
  ///
  /// In bn, this message translates to:
  /// **'আমিনের তথ্য দেওয়া নেই'**
  String get aminMissingTitle;

  /// No description provided for @aminMissingBody.
  ///
  /// In bn, this message translates to:
  /// **'রিপোর্টে আপনার নাম ও লাইসেন্সের তথ্য ছাপতে আগে \"আমিনের তথ্য\" পুরো লিখে নিন।'**
  String get aminMissingBody;

  /// No description provided for @aminMissingFill.
  ///
  /// In bn, this message translates to:
  /// **'তথ্য দিন'**
  String get aminMissingFill;

  /// No description provided for @aminMissingSkip.
  ///
  /// In bn, this message translates to:
  /// **'তথ্য ছাড়াই শেয়ার'**
  String get aminMissingSkip;

  /// No description provided for @aminFatherRequired.
  ///
  /// In bn, this message translates to:
  /// **'পিতার নাম লিখুন।'**
  String get aminFatherRequired;

  /// No description provided for @aminMobileRequired.
  ///
  /// In bn, this message translates to:
  /// **'মোবাইল নম্বর লিখুন।'**
  String get aminMobileRequired;

  /// No description provided for @aminAddressRequired.
  ///
  /// In bn, this message translates to:
  /// **'ঠিকানা লিখুন।'**
  String get aminAddressRequired;

  /// No description provided for @aminLicenseRequired.
  ///
  /// In bn, this message translates to:
  /// **'লাইসেন্স বা নিবন্ধন নম্বর লিখুন।'**
  String get aminLicenseRequired;

  /// No description provided for @plotShareChooseTitle.
  ///
  /// In bn, this message translates to:
  /// **'কীভাবে শেয়ার করবেন?'**
  String get plotShareChooseTitle;

  /// No description provided for @plotShareAsPdf.
  ///
  /// In bn, this message translates to:
  /// **'PDF ফাইল হিসেবে'**
  String get plotShareAsPdf;

  /// No description provided for @plotShareAsText.
  ///
  /// In bn, this message translates to:
  /// **'লেখা (টেক্সট) হিসেবে'**
  String get plotShareAsText;

  /// No description provided for @reportDate.
  ///
  /// In bn, this message translates to:
  /// **'তারিখ: {date}'**
  String reportDate(String date);

  /// No description provided for @reportAmount.
  ///
  /// In bn, this message translates to:
  /// **'জমির পরিমাণ'**
  String get reportAmount;

  /// No description provided for @reportAppIntro.
  ///
  /// In bn, this message translates to:
  /// **'ডিজিটাল আমিন — বাংলাদেশের জমির মাপ, হিসাব ও প্লট রেকর্ডের ডিজিটাল সহায়ক'**
  String get reportAppIntro;

  /// No description provided for @converterModeConvert.
  ///
  /// In bn, this message translates to:
  /// **'একক রূপান্তর'**
  String get converterModeConvert;

  /// No description provided for @landPriceTab.
  ///
  /// In bn, this message translates to:
  /// **'জমির মূল্য'**
  String get landPriceTab;

  /// No description provided for @landPriceSavedList.
  ///
  /// In bn, this message translates to:
  /// **'সেভ করা মূল্য'**
  String get landPriceSavedList;

  /// No description provided for @landPriceHowMuchTitle.
  ///
  /// In bn, this message translates to:
  /// **'জমির দাম কত?'**
  String get landPriceHowMuchTitle;

  /// No description provided for @landPriceAmountLabel.
  ///
  /// In bn, this message translates to:
  /// **'দাম (টাকা)'**
  String get landPriceAmountLabel;

  /// No description provided for @landPricePerUnitTitle.
  ///
  /// In bn, this message translates to:
  /// **'এই দাম কোন এককের?'**
  String get landPricePerUnitTitle;

  /// No description provided for @landPricePerUnitChip.
  ///
  /// In bn, this message translates to:
  /// **'প্রতি {unit}'**
  String landPricePerUnitChip(String unit);

  /// No description provided for @landPriceQuantityTitle.
  ///
  /// In bn, this message translates to:
  /// **'কতটুকু জমির মূল্য জানতে চান?'**
  String get landPriceQuantityTitle;

  /// No description provided for @landPriceQuantityLabel.
  ///
  /// In bn, this message translates to:
  /// **'জমির পরিমাণ'**
  String get landPriceQuantityLabel;

  /// No description provided for @landPriceTotalTitle.
  ///
  /// In bn, this message translates to:
  /// **'মোট মূল্য'**
  String get landPriceTotalTitle;

  /// No description provided for @landPriceTaka.
  ///
  /// In bn, this message translates to:
  /// **'{amount} টাকা'**
  String landPriceTaka(String amount);

  /// No description provided for @landPricePerShotok.
  ///
  /// In bn, this message translates to:
  /// **'প্রতি শতকের দাম: {amount} টাকা'**
  String landPricePerShotok(String amount);

  /// No description provided for @landPriceHint.
  ///
  /// In bn, this message translates to:
  /// **'দাম ও জমির পরিমাণ লিখলে মোট মূল্য এখানে দেখা যাবে।'**
  String get landPriceHint;

  /// No description provided for @landPriceSave.
  ///
  /// In bn, this message translates to:
  /// **'ইতিহাসে সেভ করুন'**
  String get landPriceSave;

  /// No description provided for @landPriceSavedDone.
  ///
  /// In bn, this message translates to:
  /// **'সেভ হয়েছে'**
  String get landPriceSavedDone;

  /// No description provided for @landPriceSavedMessage.
  ///
  /// In bn, this message translates to:
  /// **'মূল্যের হিসাব সেভ হয়েছে।'**
  String get landPriceSavedMessage;

  /// No description provided for @landPriceHistoryEmpty.
  ///
  /// In bn, this message translates to:
  /// **'এখনো কোনো মূল্য সেভ করা হয়নি'**
  String get landPriceHistoryEmpty;

  /// No description provided for @landPriceHistoryEmptyHint.
  ///
  /// In bn, this message translates to:
  /// **'হিসাব করে \"ইতিহাসে সেভ করুন\" চাপুন।'**
  String get landPriceHistoryEmptyHint;

  /// No description provided for @landPriceRecordAmount.
  ///
  /// In bn, this message translates to:
  /// **'জমি: {amount} {unit}'**
  String landPriceRecordAmount(String amount, String unit);

  /// No description provided for @landPriceRecordRate.
  ///
  /// In bn, this message translates to:
  /// **'দাম: {price} টাকা প্রতি {unit}'**
  String landPriceRecordRate(String price, String unit);

  /// No description provided for @landPriceDelete.
  ///
  /// In bn, this message translates to:
  /// **'মুছুন'**
  String get landPriceDelete;

  /// No description provided for @landPriceDeleted.
  ///
  /// In bn, this message translates to:
  /// **'হিসাব মুছে ফেলা হয়েছে।'**
  String get landPriceDeleted;

  /// No description provided for @landPriceUndo.
  ///
  /// In bn, this message translates to:
  /// **'ফিরিয়ে আনুন'**
  String get landPriceUndo;

  /// No description provided for @landPricePerKatha.
  ///
  /// In bn, this message translates to:
  /// **'প্রতি কাঠার দাম: {amount} টাকা'**
  String landPricePerKatha(String amount);

  /// No description provided for @guideTitle.
  ///
  /// In bn, this message translates to:
  /// **'হিসাব কীভাবে হয়'**
  String get guideTitle;

  /// No description provided for @guideIntro.
  ///
  /// In bn, this message translates to:
  /// **'খাতায় অঙ্ক কষার মতো ধাপে ধাপে দেখুন অ্যাপ কীভাবে হিসাব করে। নিজের সংখ্যা লিখে আপনার হাতের হিসাবের সঙ্গে মিলিয়ে নিন।'**
  String get guideIntro;

  /// No description provided for @guideRoundNote.
  ///
  /// In bn, this message translates to:
  /// **'প্রতিটি ধাপে পুরো মান ধরে হিসাব হয়; এখানে লেখার সময় ৩ দশমিক পর্যন্ত দেখানো হয়।'**
  String get guideRoundNote;

  /// No description provided for @guideSectionLength.
  ///
  /// In bn, this message translates to:
  /// **'মাপের একক'**
  String get guideSectionLength;

  /// No description provided for @guideSectionShape.
  ///
  /// In bn, this message translates to:
  /// **'আকৃতি'**
  String get guideSectionShape;

  /// No description provided for @guideEnterNumbers.
  ///
  /// In bn, this message translates to:
  /// **'সংখ্যা লিখলে এখানে হিসাব কষে দেখানো হবে।'**
  String get guideEnterNumbers;

  /// No description provided for @guideStepTitle.
  ///
  /// In bn, this message translates to:
  /// **'ধাপ {n}: {title}'**
  String guideStepTitle(String n, String title);

  /// No description provided for @guideAnswer.
  ///
  /// In bn, this message translates to:
  /// **'উত্তর'**
  String get guideAnswer;

  /// No description provided for @guideAmount.
  ///
  /// In bn, this message translates to:
  /// **'পরিমাণ'**
  String get guideAmount;

  /// No description provided for @guideFromUnit.
  ///
  /// In bn, this message translates to:
  /// **'যে এককে আছে'**
  String get guideFromUnit;

  /// No description provided for @guideToUnit.
  ///
  /// In bn, this message translates to:
  /// **'যে এককে চাই'**
  String get guideToUnit;

  /// No description provided for @guideConvStep1.
  ///
  /// In bn, this message translates to:
  /// **'প্রথমে বর্গফুটে নিই'**
  String get guideConvStep1;

  /// No description provided for @guideConvStep2.
  ///
  /// In bn, this message translates to:
  /// **'এবার {unit}-এ নিই'**
  String guideConvStep2(String unit);

  /// No description provided for @guideAlreadySqft.
  ///
  /// In bn, this message translates to:
  /// **'মাপ আগে থেকেই বর্গফুটে আছে, তাই এখানে কিছু করার নেই।'**
  String get guideAlreadySqft;

  /// No description provided for @guideNoteSplit.
  ///
  /// In bn, this message translates to:
  /// **'1 {unit} = 1 {parent} ÷ {n} = {parentSqft} ÷ {n} = {sqft}'**
  String guideNoteSplit(
    String unit,
    String parent,
    String n,
    String parentSqft,
    String sqft,
  );

  /// No description provided for @guideNoteSquare.
  ///
  /// In bn, this message translates to:
  /// **'1 {unit} = {side} ফুট × {side} ফুট = {sqft}'**
  String guideNoteSquare(String unit, String side, String sqft);

  /// No description provided for @guideNoteBigha.
  ///
  /// In bn, this message translates to:
  /// **'1 বিঘা = 20 নল × 20 নল = 400 বর্গ নল; 1 বর্গ নল = {sqNol}; 400 × {sqNol} = {total}'**
  String guideNoteBigha(String sqNol, String total);

  /// No description provided for @guideNoteBighaShotok.
  ///
  /// In bn, this message translates to:
  /// **'1 বিঘা = 33 শতক; 33 × {shotok} = {total}'**
  String guideNoteBighaShotok(String shotok, String total);

  /// No description provided for @guideNoteKani.
  ///
  /// In bn, this message translates to:
  /// **'1 কানি = 120 বর্গ নল (8 হাতের নল); 1 বর্গ নল = {sqNol}; 120 × {sqNol} = {total}'**
  String guideNoteKani(String sqNol, String total);

  /// No description provided for @guideNoteKaniShotok.
  ///
  /// In bn, this message translates to:
  /// **'1 কানি = 40 শতক; 40 × {shotok} = {total}'**
  String guideNoteKaniShotok(String shotok, String total);

  /// No description provided for @guideLenStep1.
  ///
  /// In bn, this message translates to:
  /// **'প্রতিটি মাপকে ফুটে নিই'**
  String get guideLenStep1;

  /// No description provided for @guideLenStep2.
  ///
  /// In bn, this message translates to:
  /// **'সব যোগ করি'**
  String get guideLenStep2;

  /// No description provided for @guideLenStep3.
  ///
  /// In bn, this message translates to:
  /// **'ফুট ও ইঞ্চিতে লিখলে'**
  String get guideLenStep3;

  /// No description provided for @guideShapeStep1.
  ///
  /// In bn, this message translates to:
  /// **'সূত্র'**
  String get guideShapeStep1;

  /// No description provided for @guideShapeStep2.
  ///
  /// In bn, this message translates to:
  /// **'সংখ্যা বসাই'**
  String get guideShapeStep2;

  /// No description provided for @guideShapeStep3.
  ///
  /// In bn, this message translates to:
  /// **'বড় এককে নিই'**
  String get guideShapeStep3;

  /// No description provided for @guideShapeFeetNote.
  ///
  /// In bn, this message translates to:
  /// **'সব মাপ ফুটে লিখুন।'**
  String get guideShapeFeetNote;

  /// No description provided for @guideFormulaRectangle.
  ///
  /// In bn, this message translates to:
  /// **'ক্ষেত্রফল = দৈর্ঘ্য × প্রস্থ'**
  String get guideFormulaRectangle;

  /// No description provided for @guideFormulaSquare.
  ///
  /// In bn, this message translates to:
  /// **'ক্ষেত্রফল = বাহু × বাহু'**
  String get guideFormulaSquare;

  /// No description provided for @guideFormulaTriangle.
  ///
  /// In bn, this message translates to:
  /// **'হেরনের সূত্র: s = (a + b + c) ÷ 2; ক্ষেত্রফল = √( s × (s − a) × (s − b) × (s − c) )'**
  String get guideFormulaTriangle;

  /// No description provided for @guideFormulaTrapezium.
  ///
  /// In bn, this message translates to:
  /// **'ক্ষেত্রফল = (সমান্তরাল বাহু ১ + সমান্তরাল বাহু ২) × উচ্চতা ÷ 2'**
  String get guideFormulaTrapezium;

  /// No description provided for @guideFormulaCircle.
  ///
  /// In bn, this message translates to:
  /// **'ক্ষেত্রফল = π × ব্যাসার্ধ × ব্যাসার্ধ (π = 3.14159265)'**
  String get guideFormulaCircle;

  /// No description provided for @guidePriceStep1.
  ///
  /// In bn, this message translates to:
  /// **'দাম প্রতি বর্গফুটে কত'**
  String get guidePriceStep1;

  /// No description provided for @guidePriceStep2.
  ///
  /// In bn, this message translates to:
  /// **'জমি বর্গফুটে কত'**
  String get guidePriceStep2;

  /// No description provided for @guidePriceStep3.
  ///
  /// In bn, this message translates to:
  /// **'মোট মূল্য'**
  String get guidePriceStep3;

  /// No description provided for @guidePriceStep4.
  ///
  /// In bn, this message translates to:
  /// **'তুলনার জন্য'**
  String get guidePriceStep4;

  /// No description provided for @plotSectionBoundaries.
  ///
  /// In bn, this message translates to:
  /// **'চৌহদ্দি'**
  String get plotSectionBoundaries;

  /// No description provided for @boundaryNorth.
  ///
  /// In bn, this message translates to:
  /// **'উত্তর'**
  String get boundaryNorth;

  /// No description provided for @boundarySouth.
  ///
  /// In bn, this message translates to:
  /// **'দক্ষিণ'**
  String get boundarySouth;

  /// No description provided for @boundaryEast.
  ///
  /// In bn, this message translates to:
  /// **'পূর্ব'**
  String get boundaryEast;

  /// No description provided for @boundaryWest.
  ///
  /// In bn, this message translates to:
  /// **'পশ্চিম'**
  String get boundaryWest;

  /// No description provided for @boundaryHelp.
  ///
  /// In bn, this message translates to:
  /// **'ঐচ্ছিক। দলিলে যেমন লেখা হয়: রাস্তা, পুকুর, করিম মিয়ার জমি ইত্যাদি।'**
  String get boundaryHelp;

  /// No description provided for @hintBoundary.
  ///
  /// In bn, this message translates to:
  /// **'{direction} দিকে কী আছে'**
  String hintBoundary(String direction);

  /// No description provided for @partitionTitle.
  ///
  /// In bn, this message translates to:
  /// **'জমির বাটোয়ারা'**
  String get partitionTitle;

  /// No description provided for @partitionIntro.
  ///
  /// In bn, this message translates to:
  /// **'মোট জমি আর প্রত্যেকের ভাগ লিখুন। কার কত পড়ল, বাকি কত থাকল ও ভাগ মিলল কি না দেখাবে। প্রস্থ দিলে কত ফুট লম্বায় পিলার বসবে তাও বলবে।'**
  String get partitionIntro;

  /// No description provided for @partitionTotalTitle.
  ///
  /// In bn, this message translates to:
  /// **'মোট জমি'**
  String get partitionTotalTitle;

  /// No description provided for @partitionTotalLabel.
  ///
  /// In bn, this message translates to:
  /// **'মোট জমির পরিমাণ'**
  String get partitionTotalLabel;

  /// No description provided for @partitionSharesTitle.
  ///
  /// In bn, this message translates to:
  /// **'প্রত্যেকের ভাগ'**
  String get partitionSharesTitle;

  /// No description provided for @partitionShareTitle.
  ///
  /// In bn, this message translates to:
  /// **'অংশ {n}'**
  String partitionShareTitle(String n);

  /// No description provided for @partitionShareLabel.
  ///
  /// In bn, this message translates to:
  /// **'এই অংশের পরিমাণ'**
  String get partitionShareLabel;

  /// No description provided for @partitionAddShare.
  ///
  /// In bn, this message translates to:
  /// **'আরেকজন যোগ করুন'**
  String get partitionAddShare;

  /// No description provided for @partitionRemoveShare.
  ///
  /// In bn, this message translates to:
  /// **'এই অংশ বাদ দিন'**
  String get partitionRemoveShare;

  /// No description provided for @partitionResultTitle.
  ///
  /// In bn, this message translates to:
  /// **'ফল'**
  String get partitionResultTitle;

  /// No description provided for @partitionEnterTotal.
  ///
  /// In bn, this message translates to:
  /// **'মোট জমির পরিমাণ লিখুন।'**
  String get partitionEnterTotal;

  /// No description provided for @partitionEnterShare.
  ///
  /// In bn, this message translates to:
  /// **'কমপক্ষে একজনের ভাগ লিখুন।'**
  String get partitionEnterShare;

  /// No description provided for @partitionBalanced.
  ///
  /// In bn, this message translates to:
  /// **'ভাগ ঠিক মিলেছে ✓'**
  String get partitionBalanced;

  /// No description provided for @partitionRemaining.
  ///
  /// In bn, this message translates to:
  /// **'বাকি জমি: {amount}'**
  String partitionRemaining(String amount);

  /// No description provided for @partitionOver.
  ///
  /// In bn, this message translates to:
  /// **'ভাগ মোট জমির চেয়ে {amount} বেশি হয়ে গেছে (!)'**
  String partitionOver(String amount);

  /// No description provided for @partitionSummaryTotal.
  ///
  /// In bn, this message translates to:
  /// **'মোট জমি: {amount}'**
  String partitionSummaryTotal(String amount);

  /// No description provided for @partitionSummaryGiven.
  ///
  /// In bn, this message translates to:
  /// **'ভাগকৃত জমি: {amount}'**
  String partitionSummaryGiven(String amount);

  /// No description provided for @partitionDisclaimer.
  ///
  /// In bn, this message translates to:
  /// **'এটা শুধু অঙ্কের হিসাব। আইনি হিস্যা আদালত বা আইনজীবী ঠিক করেন।'**
  String get partitionDisclaimer;

  /// No description provided for @partitionFixedTitle.
  ///
  /// In bn, this message translates to:
  /// **'কোন পাশ ঠিক রাখবেন? (ঐচ্ছিক)'**
  String get partitionFixedTitle;

  /// No description provided for @partitionFixedHelp.
  ///
  /// In bn, this message translates to:
  /// **'যে পাশের মাপ ঠিক রাখতে চান সেটি বাছুন ও ফুটে লিখুন। অ্যাপ দেখাবে অন্য পাশে কত ফুট কাটতে হবে ও পিলার কোথায় বসবে।'**
  String get partitionFixedHelp;

  /// No description provided for @partitionSideWidth.
  ///
  /// In bn, this message translates to:
  /// **'প্রস্থ ঠিক থাকবে'**
  String get partitionSideWidth;

  /// No description provided for @partitionSideLength.
  ///
  /// In bn, this message translates to:
  /// **'দৈর্ঘ্য ঠিক থাকবে'**
  String get partitionSideLength;

  /// No description provided for @partitionFixedLabelWidth.
  ///
  /// In bn, this message translates to:
  /// **'প্রস্থ (ফুট)'**
  String get partitionFixedLabelWidth;

  /// No description provided for @partitionFixedLabelLength.
  ///
  /// In bn, this message translates to:
  /// **'দৈর্ঘ্য (ফুট)'**
  String get partitionFixedLabelLength;

  /// No description provided for @partitionDiagramLabel.
  ///
  /// In bn, this message translates to:
  /// **'ছবি: {fixed} থাকে, {cut} দিকে কেটে ভাগ হয়'**
  String partitionDiagramLabel(String fixed, String cut);

  /// No description provided for @partitionCutDirection.
  ///
  /// In bn, this message translates to:
  /// **'{cut} দিকে কেটে ভাগ হয়'**
  String partitionCutDirection(String cut);

  /// No description provided for @partitionWordWidth.
  ///
  /// In bn, this message translates to:
  /// **'প্রস্থ'**
  String get partitionWordWidth;

  /// No description provided for @partitionWordLength.
  ///
  /// In bn, this message translates to:
  /// **'দৈর্ঘ্য'**
  String get partitionWordLength;

  /// No description provided for @partitionFeet.
  ///
  /// In bn, this message translates to:
  /// **'{feet} ফুট'**
  String partitionFeet(String feet);

  /// No description provided for @partitionFixedValue.
  ///
  /// In bn, this message translates to:
  /// **'{side} {feet} ফুট (ঠিক থাকবে)'**
  String partitionFixedValue(String side, String feet);

  /// No description provided for @partitionPillarNote.
  ///
  /// In bn, this message translates to:
  /// **'পিলার থেকে পিলারের দূরত্ব (ফুট)'**
  String get partitionPillarNote;

  /// No description provided for @partitionRemainingTitle.
  ///
  /// In bn, this message translates to:
  /// **'বাকি'**
  String get partitionRemainingTitle;

  /// No description provided for @backupExtraPrices.
  ///
  /// In bn, this message translates to:
  /// **'সেভ করা মূল্যের হিসাব: {count}টি।'**
  String backupExtraPrices(String count);

  /// No description provided for @backupExtraProfile.
  ///
  /// In bn, this message translates to:
  /// **'আমিন প্রোফাইলও আছে।'**
  String get backupExtraProfile;

  /// No description provided for @restorePrices.
  ///
  /// In bn, this message translates to:
  /// **'মূল্যের হিসাব ফিরেছে: {count}টি।'**
  String restorePrices(String count);

  /// No description provided for @restoreProfile.
  ///
  /// In bn, this message translates to:
  /// **'আমিন প্রোফাইল ফিরেছে।'**
  String get restoreProfile;

  /// No description provided for @reportCalcTitle.
  ///
  /// In bn, this message translates to:
  /// **'জমির মাপের হিসাব'**
  String get reportCalcTitle;

  /// No description provided for @reportMethodLabel.
  ///
  /// In bn, this message translates to:
  /// **'পদ্ধতি'**
  String get reportMethodLabel;

  /// No description provided for @reportInfoDate.
  ///
  /// In bn, this message translates to:
  /// **'তারিখ'**
  String get reportInfoDate;

  /// No description provided for @reportCalcInfo.
  ///
  /// In bn, this message translates to:
  /// **'হিসাবের তথ্য'**
  String get reportCalcInfo;

  /// No description provided for @reportArea.
  ///
  /// In bn, this message translates to:
  /// **'ক্ষেত্রফল'**
  String get reportArea;

  /// No description provided for @reportCalcShareText.
  ///
  /// In bn, this message translates to:
  /// **'জমির মাপের হিসাব (Digital Amin)'**
  String get reportCalcShareText;

  /// No description provided for @reportPartitionShareText.
  ///
  /// In bn, this message translates to:
  /// **'জমির বাটোয়ারা (Digital Amin)'**
  String get reportPartitionShareText;

  /// No description provided for @partitionSaved.
  ///
  /// In bn, this message translates to:
  /// **'বাটোয়ারা সেভ হয়েছে'**
  String get partitionSaved;

  /// No description provided for @partitionSavedList.
  ///
  /// In bn, this message translates to:
  /// **'সেভ করা বাটোয়ারা'**
  String get partitionSavedList;

  /// No description provided for @partitionHistoryEmpty.
  ///
  /// In bn, this message translates to:
  /// **'এখনো কোনো বাটোয়ারা সেভ করা হয়নি'**
  String get partitionHistoryEmpty;

  /// No description provided for @partitionHistoryEmptyHint.
  ///
  /// In bn, this message translates to:
  /// **'বাটোয়ারার পাতায় হিসাব করে \"সেভ করুন\" চাপুন।'**
  String get partitionHistoryEmptyHint;

  /// No description provided for @partitionRecordTitle.
  ///
  /// In bn, this message translates to:
  /// **'{count} জনের ভাগ'**
  String partitionRecordTitle(String count);

  /// No description provided for @partitionRecordTotal.
  ///
  /// In bn, this message translates to:
  /// **'মোট জমি: {amount}'**
  String partitionRecordTotal(String amount);

  /// No description provided for @partitionDelete.
  ///
  /// In bn, this message translates to:
  /// **'এই বাটোয়ারা মুছুন'**
  String get partitionDelete;

  /// No description provided for @partitionDeleted.
  ///
  /// In bn, this message translates to:
  /// **'বাটোয়ারা মোছা হয়েছে'**
  String get partitionDeleted;

  /// No description provided for @partitionOverTitle.
  ///
  /// In bn, this message translates to:
  /// **'বেশি'**
  String get partitionOverTitle;

  /// No description provided for @partitionReportSize.
  ///
  /// In bn, this message translates to:
  /// **'{side} {feet} ফুট: পিলার বসবে {start} ফুটে এবং {end} ফুটে'**
  String partitionReportSize(
    String side,
    String feet,
    String start,
    String end,
  );

  /// No description provided for @partitionSaveFailed.
  ///
  /// In bn, this message translates to:
  /// **'বাটোয়ারা সেভ করা যায়নি।'**
  String get partitionSaveFailed;

  /// No description provided for @partitionShapeTitle.
  ///
  /// In bn, this message translates to:
  /// **'জমির আকার ও মাপ'**
  String get partitionShapeTitle;

  /// No description provided for @partitionShapeRectangle.
  ///
  /// In bn, this message translates to:
  /// **'আয়তক্ষেত্র'**
  String get partitionShapeRectangle;

  /// No description provided for @partitionShapeTrapezoid.
  ///
  /// In bn, this message translates to:
  /// **'ট্রাপিজিয়াম'**
  String get partitionShapeTrapezoid;

  /// No description provided for @partitionShapeTriangle.
  ///
  /// In bn, this message translates to:
  /// **'ত্রিভুজ'**
  String get partitionShapeTriangle;

  /// No description provided for @partitionShapeHelpTrapezoid.
  ///
  /// In bn, this message translates to:
  /// **'যে দুই বাহু মুখোমুখি, পাশাপাশি চলেছে কিন্তু কখনো মিলবে না, সেই দুই বাহুর মাপ দিন। প্রত্যেকের ভাগ দুই বাহুতেই একই অনুপাতে কাটা হবে।'**
  String get partitionShapeHelpTrapezoid;

  /// No description provided for @partitionShapeHelpTriangle.
  ///
  /// In bn, this message translates to:
  /// **'যে বাহুর ওপর ভাগগুলো পাশাপাশি বসবে সেই বাহুর (ভূমি) মাপ দিন। ভূমির প্রতিটি ভাগ থেকে বিপরীত কোণ পর্যন্ত রেখা টানা হবে।'**
  String get partitionShapeHelpTriangle;

  /// No description provided for @partitionSideFirstLabel.
  ///
  /// In bn, this message translates to:
  /// **'১ম সমান্তরাল বাহুর মাপ (ফুট)'**
  String get partitionSideFirstLabel;

  /// No description provided for @partitionSideSecondLabel.
  ///
  /// In bn, this message translates to:
  /// **'২য় সমান্তরাল বাহুর মাপ (ফুট)'**
  String get partitionSideSecondLabel;

  /// No description provided for @partitionBaseLabel.
  ///
  /// In bn, this message translates to:
  /// **'ভূমির মাপ (ফুট)'**
  String get partitionBaseLabel;

  /// No description provided for @partitionTaperSideFirst.
  ///
  /// In bn, this message translates to:
  /// **'১ম বাহু'**
  String get partitionTaperSideFirst;

  /// No description provided for @partitionTaperSideSecond.
  ///
  /// In bn, this message translates to:
  /// **'২য় বাহু'**
  String get partitionTaperSideSecond;

  /// No description provided for @partitionTaperBase.
  ///
  /// In bn, this message translates to:
  /// **'ভূমি'**
  String get partitionTaperBase;

  /// No description provided for @partitionTaperLine.
  ///
  /// In bn, this message translates to:
  /// **'{side} {length} ফুট: পিলার {start}–{end}'**
  String partitionTaperLine(
    String side,
    String length,
    String start,
    String end,
  );

  /// No description provided for @partitionGivenTitle.
  ///
  /// In bn, this message translates to:
  /// **'ভাগকৃত জমি'**
  String get partitionGivenTitle;

  /// No description provided for @partitionPartners.
  ///
  /// In bn, this message translates to:
  /// **'অংশীদার: {count} জন'**
  String partitionPartners(String count);

  /// No description provided for @partitionShapeQuadrilateral.
  ///
  /// In bn, this message translates to:
  /// **'চতুর্ভুজ'**
  String get partitionShapeQuadrilateral;

  /// No description provided for @partitionShapeHelpQuad.
  ///
  /// In bn, this message translates to:
  /// **'চার বাহু আর ক–গ কর্ণের মাপ ফুটে লিখুন। কর্ণ মানে ক কোণ থেকে গ কোণ পর্যন্ত সোজা দূরত্ব। ভাগ ক–ঘ দিক থেকে খ–গ দিকে কাটা হবে।'**
  String get partitionShapeHelpQuad;

  /// No description provided for @partitionQuadLabelAB.
  ///
  /// In bn, this message translates to:
  /// **'ক–খ বাহু (ফুট)'**
  String get partitionQuadLabelAB;

  /// No description provided for @partitionQuadLabelBC.
  ///
  /// In bn, this message translates to:
  /// **'খ–গ বাহু (ফুট)'**
  String get partitionQuadLabelBC;

  /// No description provided for @partitionQuadLabelCD.
  ///
  /// In bn, this message translates to:
  /// **'গ–ঘ বাহু (ফুট)'**
  String get partitionQuadLabelCD;

  /// No description provided for @partitionQuadLabelDA.
  ///
  /// In bn, this message translates to:
  /// **'ঘ–ক বাহু (ফুট)'**
  String get partitionQuadLabelDA;

  /// No description provided for @partitionQuadLabelDiagonal.
  ///
  /// In bn, this message translates to:
  /// **'ক–গ কর্ণ (ফুট)'**
  String get partitionQuadLabelDiagonal;

  /// No description provided for @partitionQuadInvalid.
  ///
  /// In bn, this message translates to:
  /// **'এই মাপে চতুর্ভুজ হয় না। মাপগুলো আবার দেখুন, বিশেষ করে কর্ণ।'**
  String get partitionQuadInvalid;

  /// No description provided for @partitionQuadDiagramLabel.
  ///
  /// In bn, this message translates to:
  /// **'চতুর্ভুজের ছবি: কোণ ক, খ, গ, ঘ এবং ক থেকে গ কর্ণ'**
  String get partitionQuadDiagramLabel;

  /// No description provided for @partitionCornerA.
  ///
  /// In bn, this message translates to:
  /// **'ক'**
  String get partitionCornerA;

  /// No description provided for @partitionCornerB.
  ///
  /// In bn, this message translates to:
  /// **'খ'**
  String get partitionCornerB;

  /// No description provided for @partitionCornerC.
  ///
  /// In bn, this message translates to:
  /// **'গ'**
  String get partitionCornerC;

  /// No description provided for @partitionCornerD.
  ///
  /// In bn, this message translates to:
  /// **'ঘ'**
  String get partitionCornerD;

  /// No description provided for @partitionQuadSideFirst.
  ///
  /// In bn, this message translates to:
  /// **'ক–খ বাহু'**
  String get partitionQuadSideFirst;

  /// No description provided for @partitionQuadSideSecond.
  ///
  /// In bn, this message translates to:
  /// **'গ–ঘ বাহু'**
  String get partitionQuadSideSecond;

  /// No description provided for @partitionTaperCutLine.
  ///
  /// In bn, this message translates to:
  /// **'ভাগের শেষে কাটার রেখা {length} ফুট'**
  String partitionTaperCutLine(String length);

  /// No description provided for @partitionAreaOnly.
  ///
  /// In bn, this message translates to:
  /// **'মাপ থেকে জমি: {area}। মোট জমি লিখলে মিল দেখাবে।'**
  String partitionAreaOnly(String area);

  /// No description provided for @partitionAreaMatch.
  ///
  /// In bn, this message translates to:
  /// **'মাপ থেকে জমি: {area}। মোট জমির সঙ্গে মিলেছে।'**
  String partitionAreaMatch(String area);

  /// No description provided for @partitionAreaLess.
  ///
  /// In bn, this message translates to:
  /// **'মাপ থেকে জমি: {area}। মোট জমির চেয়ে {diff} কম। বাহুর মাপ বাড়ান বা মোট জমি দেখুন।'**
  String partitionAreaLess(String area, String diff);

  /// No description provided for @partitionAreaMore.
  ///
  /// In bn, this message translates to:
  /// **'মাপ থেকে জমি: {area}। মোট জমির চেয়ে {diff} বেশি। বাহুর মাপ কমান বা মোট জমি দেখুন।'**
  String partitionAreaMore(String area, String diff);

  /// No description provided for @partitionQuadSideThird.
  ///
  /// In bn, this message translates to:
  /// **'খ–গ বাহু'**
  String get partitionQuadSideThird;

  /// No description provided for @partitionQuadSideFourth.
  ///
  /// In bn, this message translates to:
  /// **'ঘ–ক বাহু'**
  String get partitionQuadSideFourth;

  /// No description provided for @partitionQuadStartTitle.
  ///
  /// In bn, this message translates to:
  /// **'সবার জমি কোন বাহু ছুঁয়ে থাকবে? (যেদিকে রাস্তা)'**
  String get partitionQuadStartTitle;

  /// No description provided for @partitionQuadStartAd.
  ///
  /// In bn, this message translates to:
  /// **'ঘ–ক বাহু (উত্তর)'**
  String get partitionQuadStartAd;

  /// No description provided for @partitionQuadStartBc.
  ///
  /// In bn, this message translates to:
  /// **'খ–গ বাহু (দক্ষিণ)'**
  String get partitionQuadStartBc;

  /// No description provided for @partitionQuadStartAb.
  ///
  /// In bn, this message translates to:
  /// **'ক–খ বাহু (পূর্ব)'**
  String get partitionQuadStartAb;

  /// No description provided for @partitionQuadStartCd.
  ///
  /// In bn, this message translates to:
  /// **'গ–ঘ বাহু (পশ্চিম)'**
  String get partitionQuadStartCd;

  /// No description provided for @partitionQuadDiagTitle.
  ///
  /// In bn, this message translates to:
  /// **'কোন কর্ণের মাপ দেবেন?'**
  String get partitionQuadDiagTitle;

  /// No description provided for @partitionQuadDiagAc.
  ///
  /// In bn, this message translates to:
  /// **'ক–গ কর্ণ'**
  String get partitionQuadDiagAc;

  /// No description provided for @partitionQuadDiagBd.
  ///
  /// In bn, this message translates to:
  /// **'খ–ঘ কর্ণ'**
  String get partitionQuadDiagBd;

  /// No description provided for @partitionQuadLabelDiagonalBd.
  ///
  /// In bn, this message translates to:
  /// **'খ–ঘ কর্ণ (ফুট)'**
  String get partitionQuadLabelDiagonalBd;

  /// No description provided for @partitionQuadCornerTitle.
  ///
  /// In bn, this message translates to:
  /// **'অংশ ১ কোন কোণ থেকে শুরু হবে?'**
  String get partitionQuadCornerTitle;

  /// No description provided for @partitionQuadFromCorner.
  ///
  /// In bn, this message translates to:
  /// **'{corner} কোণ থেকে'**
  String partitionQuadFromCorner(String corner);

  /// No description provided for @partitionQuadNote.
  ///
  /// In bn, this message translates to:
  /// **'অংশ ১ {corner} কোণ থেকে শুরু; দূরত্ব {side} ধরে গোনা'**
  String partitionQuadNote(String corner, String side);

  /// No description provided for @partitionQuadSideName.
  ///
  /// In bn, this message translates to:
  /// **'{from}–{to} বাহু'**
  String partitionQuadSideName(String from, String to);

  /// No description provided for @backupExtraPartitions.
  ///
  /// In bn, this message translates to:
  /// **'সেভ করা বাটোয়ারা: {count}টি।'**
  String backupExtraPartitions(String count);

  /// No description provided for @restorePartitions.
  ///
  /// In bn, this message translates to:
  /// **'বাটোয়ারা ফিরেছে: {count}টি।'**
  String restorePartitions(String count);

  /// No description provided for @historyCreatePlot.
  ///
  /// In bn, this message translates to:
  /// **'এই হিসাব থেকে প্লট বানান'**
  String get historyCreatePlot;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['bn', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
