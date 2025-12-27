import 'package:flutter/material.dart';
import 'package:samora_grill/components/button_component.dart';
import 'package:samora_grill/main_navigation.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  final List<_OnboardingData> pages = [
    _OnboardingData(
      image: 'assets/images/splash_one.png',
      title: 'All your favorites',
      subtitle:
          'Get all your loved foods in one place,\nyou just place the order — we do the rest.',
    ),
    _OnboardingData(
      image: 'assets/images/chef.png',
      title: 'Order from choosen chefs',
      subtitle:
          'Select from a variety of\nprofessional chefs ready to cook for you.',
    ),
    _OnboardingData(
      image: 'assets/images/dellivery_one.png',
      title: 'Free & Fast Delivery',
      subtitle:
          'Enjoy free delivery on all orders\nabove \$20 with quick turnaround times.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              itemCount: pages.length,
              itemBuilder: (context, index) {
                return _buildOnboardingPage(context, pages[index]);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 32),
            child: SmoothPageIndicator(
              controller: _pageController,
              count: pages.length,
              effect: const WormEffect(
                dotHeight: 8,
                dotWidth: 8,
                activeDotColor: Colors.orange,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
            child: currentIndex == pages.length - 1
                ? ButtonComponent(
                    text: 'Get Started',
                    buttonColor: Colors.orange,
                    ontap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MainNavigation()),
                    ),
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {
                          _pageController.jumpToPage(pages.length - 1);
                        },
                        child: const Text(
                          'Skip',
                          style: TextStyle(fontSize: 16, color: Colors.black54),
                        ),
                      ),
                      ButtonComponent(
                        text: 'Next',
                        buttonColor: Colors.orange,
                        ontap: () =>
                            _pageController.jumpToPage(pages.length + 1),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildOnboardingPage(BuildContext context, _OnboardingData data) {
    final size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Transform.scale(
            scale: 1.2,
            child: Image.asset(data.image, width: size.width * 0.8),
          ),
          const SizedBox(height: 32),
          Text(
            data.title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          Text(
            data.subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.black.withOpacity(0.6),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingData {
  final String image;
  final String title;
  final String subtitle;

  _OnboardingData({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}
