import 'package:flutter/material.dart';
import 'main_page.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  _navigateToHome() async {
    await Future.delayed(const Duration(milliseconds: 2500));
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("+", style: TextStyle(fontSize: 110, fontWeight: FontWeight.bold, color: Colors.green)),
              SizedBox(height: 10),
              Text("iHealth", style: TextStyle(fontSize: 50, color: Color(0xFF4D4C4C), fontWeight: FontWeight.bold)),
              Text("Health first", style: TextStyle(fontSize: 14, color: Color(0xFF4D4C4C))),
            ],
          ),
        ),
      ),
    );
  }
}