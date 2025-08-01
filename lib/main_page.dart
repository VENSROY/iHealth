import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'login.dart';
import 'providers/onboarding_provider.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  final List<Map<String, String>> _pages = const [
    {
      "title": "Find pharmacy near you",
      "subtitle": "It's easy to find pharmacy that is near to your location. With just one tap.",
    },
    {
      "title": "Search with our database",
      "subtitle": "It's easy to find pharmacy that is near to your location. With just one tap.",
    },
    {
      "title": "Get delivery on your door",
      "subtitle": "It's easy to find pharmacy that is near to your location. With just one tap.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Provide OnboardingProvider locally to this screen's widget tree
    return ChangeNotifierProvider(
      create: (_) => OnboardingProvider(),
      // Consumer rebuilds its child when the provider calls notifyListeners()
      child: Consumer<OnboardingProvider>(
        builder: (context, provider, child) {
          return Scaffold(
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 34, vertical: 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: PageView.builder(
                      controller: provider.controller, // Use controller from provider
                      onPageChanged: provider.onPageChanged, // Call method on provider
                      itemCount: _pages.length,
                      itemBuilder: (context, index) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 10.0),
                              child: Container(
                                width: 243,
                                height: 258,
                                decoration: BoxDecoration(color: Colors.grey[300]),
                              ),
                            ),
                            const SizedBox(height: 50),
                            SizedBox(
                              width: 243,
                              child: Text(
                                _pages[index]['title']!,
                                style: const TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  color: Color.fromRGBO(77, 76, 76, 1),
                                ),
                              ),
                            ),
                            const SizedBox(height: 50),
                            SizedBox(
                              width: 243,
                              child: Text(
                                _pages[index]['subtitle']!,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Color.fromRGBO(144, 143, 143, 1),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: SmoothPageIndicator(
                      controller: provider.controller, // Use controller from provider
                      count: _pages.length,
                      effect: const ExpandingDotsEffect(
                        activeDotColor: Colors.green,
                        dotColor: Colors.grey,
                        dotHeight: 10,
                        dotWidth: 10,
                        spacing: 10,
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const Login())),
                        style: ElevatedButton.styleFrom(
                          fixedSize: const Size(134, 52),
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text("Get Started"),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const Login())),
                        child: const Text("Skip", style: TextStyle(color: Colors.black)),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}