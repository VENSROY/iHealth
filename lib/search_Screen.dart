import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/search_provider.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SearchProvider(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 1,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          title: Consumer<SearchProvider>(
            builder: (context, provider, child) {
              return SizedBox(
                width: MediaQuery.of(context).size.width * 0.7,
                child: TextField(
                  controller: provider.searchController,
                  autofocus: true,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    hintText: "Search for pharmacy",
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: provider.searchController.text.isNotEmpty ? IconButton(icon: const Icon(Icons.cancel), onPressed: provider.clearSearch) : null,
                    filled: true,
                    fillColor: Colors.grey[100],
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                ),
              );
            },
          ),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel"))],
        ),
        body: Center(child: Text('Search Results will appear here', style: TextStyle(color: Colors.grey[600]))),
      ),
    );
  }
}