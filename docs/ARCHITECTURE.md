# স্থাপত্যের নিয়ম

ছোট দলের জন্য সহজ, ফিচার-ভিত্তিক কাঠামো। লক্ষ্য: নতুন ডেভেলপারও যেন সহজে বুঝতে পারে।

## ফোল্ডার

- `lib/app` : থিম, রঙ, রাউটার (`go_router`), স্ক্যাফোল্ড
- `lib/core` : একাধিক ফিচারের সাধারণ জিনিস: সেটিংস, ভাষা (`l10n`), সংখ্যার ধরন, স্টোরেজ,
  ফাইল/শেয়ার, ধ্রুবক মান
- `lib/features/presentation/screens/<ফিচার>` : প্রতিটি ফিচার নিজের ফোল্ডারে (calculator, converter,
  plot, history, backup, settings, onboarding …)
- `lib/shared` : একাধিক ফিচারে ব্যবহৃত ওয়িজেট ও ইউটিলিটি
- `lib/l10n` : `app_bn.arb`, `app_en.arb` ও তৈরি হওয়া `app_localizations`
- `test` : `lib`-এর কাঠামো ধরে টেস্ট

## ফিচারের ভেতরে (যতটা দরকার ততটাই)

`models` (ডেটা) → `providers` (Riverpod) → `screens` ও `widgets` (UI), সঙ্গে `utils` (বিশুদ্ধ
হিসাব)।
বড় ফিচারে (যেমন plot) `data` / `domain` / `presentation` আলাদা।

## নিয়ম

1. **স্টেট:** Riverpod (`Notifier`/`AsyncNotifier`)। স্ক্রিন শুধু দেখায়, হিসাব ও সিদ্ধান্ত থাকে
   provider বা `utils`-এ।
2. **নির্ভরতার দিক:** UI → provider → data। নিচের স্তর কখনো উপরের স্তর import করে না। এক ফিচার অন্য
   ফিচারের ভেতরের ফাইল সরাসরি import করবে না; সবার লাগলে `core` বা `shared`-এ নিন।
3. **ম্যাজিক নাম্বার নয়:** জমির মান শুধু `lib/core/constants`
   -এ ([LAND_UNITS_REFERENCE.md](LAND_UNITS_REFERENCE.md))।
4. **লেখা:** সব ব্যবহারকারী-দৃশ্য লেখা ARB-তে; `context.l10n` (ওয়িজেটে) বা `appL10n` (ওয়িজেটের
   বাইরে)। সংখ্যা দেখাতে `.localized`।
5. **স্থানীয় ডেটা:** `shared_preferences`, JSON আকারে (`core/storage`)। ব্যাকআপ এই JSON-ই ফাইলে
   সংরক্ষণ করে।
6. **সময়:** `DateTime.now()` সরাসরি নয়, `clockProvider` ব্যবহার করুন (টেস্ট সহজ হয়)।
7. **অ্যাক্সেসিবিলিটি ও সহজ UI:** বড় সিস্টেম ফন্টে যেন লেখা না কাটে (ellipsis/`FittedBox` দিয়ে
   লুকানো নয়), ট্যাপ টার্গেট ≥ ৪৮ dp, অবস্থা শুধু রঙে নয় (আইকন + লেখা), আইকন-বাটনে `tooltip`।
8. **ফাইলের আকার:** সাধারণত ≤ ১২০ লাইন; বড় হলে ভাগ করুন।
9. **কমিটের আগে:** `dart format lib test`, `flutter analyze` (শূন্য সমস্যা), `flutter test` (সব
   পাস)।
10. **গোপন ফাইল:** `key.properties`, `*.jks`, `.env` কখনো কমিট নয়।
