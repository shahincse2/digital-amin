import 'package:flutter/material.dart';

class MainNavProvider extends ChangeNotifier {
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  void changeIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  void moveToCategoryScreen() {
    changeIndex(1);
  }

  void backToHomeScreen() {
    changeIndex(0);
  }
}