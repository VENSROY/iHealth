import 'package:flutter/material.dart';

class OnboardingProvider with ChangeNotifier {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  PageController get controller => _controller;
  int get currentIndex => _currentIndex;

  void onPageChanged(int index) {
    _currentIndex = index;
    notifyListeners(); // Notifies UI to update the page indicator.
  }

  // It's crucial to dispose of controllers to avoid memory leaks.
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}