import 'package:flutter/material.dart';

class DashboardProvider extends ChangeNotifier {
  int bottomIndex = 0;

  void changeTab(int index) {
    bottomIndex = index;
    notifyListeners();
  }
}
