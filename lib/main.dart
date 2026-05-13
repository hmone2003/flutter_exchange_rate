// import 'package:country_flags/country_flags.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_application_api/consts/currencies.dart';
// import 'package:flutter_application_api/provider/calculation_provider.dart';
// import 'package:flutter_application_api/provider/forex_provider.dart';
// import 'package:flutter_application_api/screen/currency_detail.dart';
// import 'package:provider/provider.dart';

// void main() {
//   runApp(
//     MultiProvider(
//       providers: [
//         ChangeNotifierProvider(create: (context) => ForexProvider()),
//         ChangeNotifierProvider(create: (context) => CalculationProvider()),
//       ],
//       child: const MyApp(),
//     ),
//   );
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Exchange Rate App',
//       home: Scaffold(
//         appBar: AppBar(title: const Text('Currency')),
//         body: Body(),
//       ),
//     );
//   }
// }

// class Body extends StatefulWidget {
//   const Body({super.key});

//   @override
//   State<Body> createState() => _BodyState();
// }

// class _BodyState extends State<Body> {
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       context.read<ForexProvider>().loadRates();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final forexProvider = context.watch<ForexProvider>();

//     return Column(
//       children: [
//         if (forexProvider.isLoading)
//           const Center(
//             child: Padding(
//               padding: EdgeInsets.all(20.0),
//               child: CircularProgressIndicator(),
//             ),
//           )
//         else if (forexProvider.exchangeRate != null)
//           Expanded(
//             child: ListView.builder(
//               itemCount: forexProvider.exchangeRate!.rates.length,
//               itemBuilder: (context, index) {
//                 String currency = forexProvider.exchangeRate!.rates.keys
//                     .elementAt(index);
//                 String rateValue = forexProvider.exchangeRate!.rates.values
//                     .elementAt(index);

//                 return InkWell(
//                   onTap: () {
//                     context.read<CalculationProvider>().resetCalculation();
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder:
//                             (context) => CurrencyDetail(
//                               currency: currency,
//                               rate: rateValue,
//                             ),
//                       ),
//                     );
//                   },
//                   child: Card(
//                     margin: const EdgeInsets.symmetric(
//                       horizontal: 12,
//                       vertical: 6,
//                     ),
//                     child: ListTile(
//                       contentPadding: const EdgeInsets.symmetric(
//                         horizontal: 16,
//                         vertical: 8,
//                       ),

//                       // leading: CircleAvatar(
//                       //   // backgroundColor: Colors.blue.shade100,
//                       //   // child: Text(
//                       //   //   currency,
//                       //   //   style: const TextStyle(
//                       //   //     fontSize: 10,
//                       //   //     fontWeight: FontWeight.bold,
//                       //   //   ),
//                       //   // ),
//                       // ),
//                       leading: CircleAvatar(
//                         child: ClipOval(
//                           child: CountryFlag.fromCountryCode(
//                             (currency == "EUR")
//                                 ? "EU"
//                                 : currency.substring(0, 2),
//                           ),
//                         ),
//                       ),
//                       title: Text(
//                         currency,
//                         style: const TextStyle(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 18,
//                         ),
//                       ),
//                       subtitle: Text(currencies[currency] ?? "-"),
//                       trailing: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         crossAxisAlignment: CrossAxisAlignment.end,
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Text(
//                             rateValue,
//                             style: const TextStyle(
//                               color: Colors.green,
//                               fontWeight: FontWeight.bold,
//                               fontSize: 16,
//                             ),
//                           ),
//                           Text(
//                             'MMK',
//                             style: TextStyle(
//                               fontWeight: FontWeight.w500,
//                               fontSize: 14,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           )
//         else
//           const Center(child: Text("No data found!")),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_application_api/provider/calculation_provider.dart';
import 'package:flutter_application_api/provider/forex_provider.dart';
import 'package:flutter_application_api/screen/splash_screen.dart'; // SplashScreen ကို import လုပ်ပါ
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ForexProvider()),
        ChangeNotifierProvider(create: (context) => CalculationProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Exchange Rate App',
      theme: ThemeData(useMaterial3: true, primarySwatch: Colors.blue),
      home: const SplashScreen(),
    );
  }
}
