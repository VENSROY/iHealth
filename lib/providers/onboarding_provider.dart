import 'package:flutter/material.dart';

class OnboardingProvider with ChangeNotifier {
  final PageController pageController = PageController();

  void onPageChanged(int index) {
    // This provider currently just holds the controller.
    // State changes are handled by the page indicator package itself.
    // You could add logic here if needed.
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}