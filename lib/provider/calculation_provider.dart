import 'package:flutter/material.dart';

class CalculationProvider extends ChangeNotifier {
  double _toMMKResult = 0.0;
  double _fromMMKResult = 0.0;

  double get toMMKResult => _toMMKResult;
  double get fromMMKResult => _fromMMKResult;

  void calculateToMMK(String inputAmount, String rawRate) {
    if (inputAmount.isEmpty) {
      _toMMKResult = 0.0;
    } else {
      try {
        double rate = double.parse(rawRate.replaceAll(',', ''));
        double amount = double.tryParse(inputAmount) ?? 0.0;
        _toMMKResult = amount * rate;
      } catch (e) {
        _toMMKResult = 0.0;
      }
    }
    notifyListeners();
  }

  void calculateFromMMK(String mmkAmount, String rawRate) {
    if (mmkAmount.isEmpty) {
      _fromMMKResult = 0.0;
    } else {
      try {
        double rate = double.parse(rawRate.replaceAll(',', ''));
        double mmk = double.tryParse(mmkAmount) ?? 0.0;
        _fromMMKResult = mmk / rate;
      } catch (e) {
        _fromMMKResult = 0.0;
      }
    }
    notifyListeners();
  }

  void resetCalculation() {
    _toMMKResult = 0.0;
    _fromMMKResult = 0.0;
    notifyListeners();
  }
}
