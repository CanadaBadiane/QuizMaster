import 'package:flutter/material.dart';

class SnowProvider extends ChangeNotifier {
  bool _showSnow = false;

  bool get showSnow => _showSnow;

  void toggleSnow() {
    _showSnow = !_showSnow;
    notifyListeners();
  }
}
