import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:m_task/otp.dart';
import 'package:provider/provider.dart';
import 'providers/login_provider.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LoginProvider(),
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
                  const Text("We will send a one time SMS message. Carrier rates may apply.",
                      textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: Color(0xFF4D4C4C))),
                  const SizedBox(height: 30),
                  IntlPhoneField(
                    decoration: const InputDecoration(labelText: 'Phone Number', border: OutlineInputBorder()),
                    initialCountryCode: 'IN',
                  ),
                  const SizedBox(height: 30),
                  Consumer<LoginProvider>(
                    builder: (context, provider, child) {
                      return ElevatedButton(
                        onPressed: provider.isLoading
                            ? null
                            : () async {
                          await provider.signInWithPhone();
                          if (context.mounted) {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const Otp()));
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          fixedSize: const Size(134, 52),
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: provider.isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text("Next"),
                      );
                    },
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