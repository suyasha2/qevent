import 'package:flutter/material.dart';
import 'package:qevent/pages/login_pages.dart';
import 'package:qevent/routes/app_route.dart';
import 'package:qevent/widget/button_widget.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  // Variables
  final PageController pageController = PageController();
  int currentIndex = 0;

  final _gap = const SizedBox(height: 16);

  // Data
  final List<String> titles = [
    "Find your people.",
    "Discover events.",
    "Connect and grow.",
  ];

  final List<String> descriptions = [
    "Discover experiences you love. Register in a few taps and make your next plan a great one.",
    "Browse through hundreds of events happening around you. From tech to music, we have it all.",
    "Meet like-minded individuals and build your network at the best college events.",
  ];

  // Images
  final List<String> images = [
   "assets/image/onboarding_1qr.jpeg",
    "assets/image/onboarding_2qr.jpeg",
    "assets/image/onboarding_3qr.jpeg",
  ];

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void goToLogin() {
    Navigator.pushReplacementNamed(context, AppRoute.loginRoute);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Skip Button
              Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: goToLogin,
                  child: Text(
                    "Skip",
                    style: TextStyle(
                      fontFamily: 'OpenSans',
                      color: Colors.blue,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              _gap,
              _gap,

              // PageView
              Expanded(
                child: PageView.builder(
                  controller: pageController,
                  onPageChanged: (idx) {
                    setState(() {
                      currentIndex = idx;
                    });
                  },
                  itemCount: titles.length,
                  itemBuilder: (context, idx) {
                    return Column(
                      children: [
                        // Image
                        Image.asset(
                          images[idx],
                          height: 340,
                          errorBuilder: (context, error, stackTrace) => const SizedBox(
                            height: 340,
                            child: Icon(Icons.image, size: 80, color: Colors.grey),
                          ),
                        ),

                        _gap,
                        _gap,
                        _gap,

                        Text(
                          titles[idx],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'OpenSans',
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),

                        _gap,

                        Text(
                          descriptions[idx],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey[600],
                            height: 1.5,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              // Dots
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  titles.length,
                  (idx) => buildDot(idx),
                ),
              ),

              _gap,
              _gap,

              // Get Started button
              ButtonWidget(
                text: currentIndex == titles.length - 1 ? "Get Started" : "Next",
                icon: Icons.arrow_forward,
                onPressed: () {
                  if (currentIndex == titles.length - 1) {
                    goToLogin();
                  } else {
                    pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeIn,
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Dot Indicator
  Widget buildDot(int idx) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(right: 8),
      height: 8,
      width: currentIndex == idx ? 20 : 8,
      decoration: BoxDecoration(
        color: currentIndex == idx ? Colors.blue : Colors.grey[300],
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}