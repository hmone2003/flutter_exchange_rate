import 'package:flutter/material.dart';
import 'package:flutter_application_api/api_helper/api_helper.dart';
import 'package:flutter_application_api/model/exchange_rate.dart';

class ForexProvider extends ChangeNotifier {
  final apiHelper = ApiHelper();
  ExchangeRate? _exchangeRate;
  bool _isLoading = false;

  ExchangeRate? get exchangeRate => _exchangeRate;
  bool get isLoading => _isLoading;

  Future<void> loadRates() async {
    _isLoading = true;
    notifyListeners(); // Tell UI to show loading spinner

    try {
      _exchangeRate = await apiHelper.getExchangeRate();
    } catch (e) {
      debugPrint("Error fetching data: $e");
    } finally {
      _isLoading = false;
      notifyListeners(); // Tell UI to display the data
    }
  }
}
