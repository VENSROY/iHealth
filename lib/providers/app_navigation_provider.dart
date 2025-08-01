import 'package:flutter/material.dart';
import 'package:m_task/home.dart';

class AppNavigationProvider with ChangeNotifier {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  static final List<Widget> pages = [
    const HomeContent(),
    const Center(child: Text('Cart Page')),
    const InboxScreen(),
    const AccountPage(), // Using the extracted AccountPage widget
  ];

  void setIndex(int index) {
    _selectedIndex = index;
    notifyListeners(); // This notifies the UI to rebuild.
  }
}