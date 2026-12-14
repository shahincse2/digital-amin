import 'package:flutter_riverpod/flutter_riverpod.dart';

/// নিচের নেভিগেশন বারের বর্তমান ট্যাব (০ = হোম)।
class MainNavNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void changeIndex(int index) => state = index;

  void backToHome() => state = 0;
}

final mainNavIndexProvider = NotifierProvider<MainNavNotifier, int>(
  MainNavNotifier.new,
);
