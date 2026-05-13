import 'package:flutter_application_api/model/exchange_rate.dart';
import 'package:http/http.dart' as http;

String url = 'forex.cbm.gov.mm';
String route = 'api/latest';

class ApiHelper {
  Future<ExchangeRate?> getExchangeRate() async {
    var uri = Uri.http(url, route);
    var response = await http.get(uri);
    // print('Response status: ${response.statusCode}');
    // print('Response body: ${response.body}');

    try {
      final resp = await http.get(uri);

      if (resp.statusCode == 200) {
        return exchangeRateFromJson(response.body);
      }
      return null;
    } catch (e) {
      throw Exception(e.toString());
    } finally {}
  }
}
