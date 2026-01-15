import 'package:flutter/material.dart';

class OtpProvider with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> verifyOtp() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2)); // Simulate API call

    _isLoading = false;
    notifyListeners();
  }
}