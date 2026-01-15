import 'package:flutter/material.dart';

class SearchProvider with ChangeNotifier {
  final TextEditingController searchController = TextEditingController();

  SearchProvider() {
    searchController.addListener(() {
      notifyListeners(); // To update UI based on text input, e.g., show/hide cancel button
    });
  }

  void clearSearch() {
    searchController.clear();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}