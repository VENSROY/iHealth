import 'package:flutter/material.dart';
import 'package:m_task/home.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'login.dart';
import 'providers/onboarding_provider.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  static const List<Map<String, String>> _pages = [
    {"title": "Find pharmacy near you", "subtitle": "It's easy to find a pharmacy that is near to your location. With just one tap."},
    {"title": "Search with our database", "subtitle": "Search our extensive database for medicines and health products."},
    {"title": "Get delivery on your door", "subtitle": "Your order will be delivered to your doorstep quickly and safely."},
  ];

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OnboardingProvider(),
      child: Scaffold(
        body: Consumer<OnboardingProvider>(
          builder: (context, provider, child) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 34, vertical: 50),
              child: Column(
                children: [
                  Expanded(
                    child: PageView.builder(
                      controller: provider.pageController,
                      itemCount: _pages.length,
                      itemBuilder: (context, index) => OnboardingPageContent(
                        title: _pages[index]['title']!,
                        subtitle: _pages[index]['subtitle']!,
                      ),
                    ),
                  ),
                  SmoothPageIndicator(
                    controller: provider.pageController,
                    count: _pages.length,
                    effect: const ExpandingDotsEffect(
                      activeDotColor: Colors.green,
                      dotColor: Colors.grey,
                      dotHeight: 10,
                      dotWidth: 10,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                      TextButton(
                        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const HomeScreen())),
                        child: const Text("Skip", style: TextStyle(color: Colors.black)),
                      ),
                    ],
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class OnboardingPageContent extends StatelessWidget {
  final String title;
  final String subtitle;
  const OnboardingPageContent({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 10.0),
          child: Container(width: 243, height: 258, decoration: BoxDecoration(color: Colors.grey[300])),
        ),
        const SizedBox(height: 50),
        SizedBox(width: 243, child: Text(title, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Color.fromRGBO(77, 76, 76, 1)))),
        const SizedBox(height: 50),
        SizedBox(width: 243, child: Text(subtitle, style: const TextStyle(fontSize: 16, color: Color.fromRGBO(144, 143, 143, 1)))),
      ],
    );
  }
}