import 'package:flutter/material.dart';
import 'package:m_task/home.dart';
import 'package:provider/provider.dart';
import 'providers/otp_provider.dart';

class Otp extends StatelessWidget {
  const Otp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OtpProvider(),
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("+", style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.green)),
                  const Text("iHealth", style: TextStyle(fontSize: 20, color: Color(0xFF4D4C4C), fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  const Text("Submit the 4 digit code you got on your provided number.", textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: Color(0xFF4D4C4C))),
                  const SizedBox(height: 30),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [for (int i = 0; i < 4; i++) const OtpBox()]),
                  const SizedBox(height: 30),
                  Consumer<OtpProvider>(
                    builder: (context, provider, child) {
                      return ElevatedButton(
                        onPressed: provider.isLoading
                            ? null
                            : () async {
                          await provider.verifyOtp();
                          if (context.mounted) {
                            Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const HomeScreen()), (route) => false);
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          fixedSize: const Size(134, 52),
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: provider.isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text("Verify"),
                      );
                    },
                  ),
                  const SizedBox(height: 50),
                  const Text("Didn't receive an OTP? Resend", style: TextStyle(decoration: TextDecoration.underline, color: Colors.grey)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class OtpBox extends StatelessWidget {
  const OtpBox({super.key});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 52,
      height: 52,
      child: TextField(
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        keyboardType: TextInputType.number,
        maxLength: 1,
        decoration: InputDecoration(counterText: "", border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
      ),
    );
  }
}