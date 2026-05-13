import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_api/provider/calculation_provider.dart';
import 'package:provider/provider.dart';

class CurrencyDetail extends StatelessWidget {
  final String currency;
  final String rate;

  const CurrencyDetail({super.key, required this.currency, required this.rate});

  @override
  Widget build(BuildContext context) {
    final calcProvider = context.watch<CalculationProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text('Exchange Rate Details'),
        backgroundColor: Colors.blue.shade50,
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.blue.shade50, Colors.white],
          ),
        ),
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: SingleChildScrollView(
            child: SizedBox(
              width: 500,
              child: Column(
                spacing: 10,
                children: [
                  // Row(
                  //   children: [
                  //     CountryFlag.fromCountryCode(
                  //       (currency == "EUR") ? "EU" : currency.substring(0, 2),
                  //     ),
                  //     Spacer(),
                  //     CountryFlag.fromCountryCode("MM"),
                  //     SizedBox(width: 20),
                  //   ],
                  // ),
                  // Text(
                  //   "1 $currency => $rate MMK",
                  //   style: const TextStyle(
                  //     fontSize: 18,
                  //     fontWeight: FontWeight.bold,
                  //   ),
                  // ),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          "${calcProvider.toMMKResult.toStringAsFixed(2)} MMK",
                          style: const TextStyle(
                            fontSize: 24,
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              currency,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Spacer(),
                            Text(
                              'MMK',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        TextField(
                          onChanged:
                              (value) => context
                                  .read<CalculationProvider>()
                                  .calculateToMMK(value, rate),
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            // border: OutlineInputBorder(
                            //   borderRadius: BorderRadius.circular(10),
                            //   borderSide: BorderSide(color: Colors.black),
                            // ),
                            filled: true,
                            fillColor: Colors.white70,
                            prefixIcon: CountryFlag.fromCountryCode(
                              (currency == "EUR")
                                  ? "EU"
                                  : currency.substring(0, 2),
                            ),
                            label: Text("Enter amount in $currency"),
                            //suffixText: currency,
                            suffixIcon: CountryFlag.fromCountryCode("MM"),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: Icon(Icons.swap_vert, color: Colors.white),
                    ),
                  ),
                  SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          "${calcProvider.fromMMKResult.toStringAsFixed(2)} $currency",
                          style: const TextStyle(
                            fontSize: 28,
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              'MMK',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Spacer(),
                            Text(
                              currency,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        TextField(
                          onChanged:
                              (value) => context
                                  .read<CalculationProvider>()
                                  .calculateFromMMK(value, rate),
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white70,
                            prefixIcon: CountryFlag.fromCountryCode("MM"),
                            label: Text("Enter amount in MMK"),
                            //suffixText: "MMK",
                            suffixIcon: CountryFlag.fromCountryCode(
                              (currency == "EUR")
                                  ? "EU"
                                  : currency.substring(0, 2),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
