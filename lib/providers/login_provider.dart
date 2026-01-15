import 'package:flutter/material.dart';

class LoginProvider with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> signInWithPhone() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 5)); // Simulate API call

    _isLoading = false;
    notifyListeners();
  }
}