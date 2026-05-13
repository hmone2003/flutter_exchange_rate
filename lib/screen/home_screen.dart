import 'package:country_flags/country_flags.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_api/consts/currencies.dart';
import 'package:flutter_application_api/provider/calculation_provider.dart';
import 'package:flutter_application_api/provider/forex_provider.dart';
import 'package:flutter_application_api/screen/currency_detail.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ForexProvider>().loadRates();
    });
  }

  @override
  Widget build(BuildContext context) {
    final forexProvider = context.watch<ForexProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Currency Rates'),
        backgroundColor: Colors.blue.shade50,
        centerTitle: true,
      ),
      body: Column(
        children: [
          if (forexProvider.isLoading)
            const Expanded(child: Center(child: CircularProgressIndicator()))
          else if (forexProvider.exchangeRate != null)
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => context.read<ForexProvider>().loadRates(),
                child: ListView.builder(
                  itemCount: forexProvider.exchangeRate!.rates.length,
                  itemBuilder: (context, index) {
                    String currency = forexProvider.exchangeRate!.rates.keys
                        .elementAt(index);
                    String rateValue = forexProvider.exchangeRate!.rates.values
                        .elementAt(index);

                    return InkWell(
                      onTap: () {
                        context.read<CalculationProvider>().resetCalculation();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => CurrencyDetail(
                                  currency: currency,
                                  rate: rateValue,
                                ),
                          ),
                        );
                      },
                      child: Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          leading: CircleAvatar(
                            child: ClipOval(
                              child: CountryFlag.fromCountryCode(
                                (currency == "EUR")
                                    ? "EU"
                                    : (currency == "GBP"
                                        ? "GB"
                                        : currency.substring(0, 2)),
                              ),
                            ),
                          ),
                          title: Text(
                            currency,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          subtitle: Text(currencies[currency] ?? "-"),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                rateValue,
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const Text('MMK', style: TextStyle(fontSize: 12)),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            )
          else
            const Expanded(child: Center(child: Text("No data found!"))),
        ],
      ),
    );
  }
}
