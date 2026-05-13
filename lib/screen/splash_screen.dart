import 'package:flutter/material.dart';
import 'package:flutter_application_api/screen/home_screen.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App Logo
            LottieBuilder.asset(
              'assets/images/Analytics.json',
              width: 250,
              height: 250,
              fit: BoxFit.contain,
            ),
            // Icon(
            //   Icons.currency_exchange,
            //   size: 100,
            //   color: Colors.blue.shade800,
            // ),
            const SizedBox(height: 20),
            const Text(
              "CBM Currency Rates",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
