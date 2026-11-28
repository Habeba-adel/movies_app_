import 'package:flutter/material.dart';
import 'package:movies_app_c20/ui/onboarding/onboarding_buttons.dart';
import 'package:movies_app_c20/ui/onboarding/onboarding_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _onNext() async {
    final isLastPage =
        _currentIndex == OnboardingModel.onboardingList.length - 1;

    if (isLastPage) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isOnboardingSeen', true);

      if (!mounted) return;
      // هنا التنقل للشاشة اللي بعد الـ Onboarding (مثلاً Login أو Home)
      // Navigator.pushReplacementNamed(context, '/home');
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _onBack() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = OnboardingModel.onboardingList;
    final isLastPage = _currentIndex == items.length - 1;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFF121312),
      body: PageView.builder(
        controller: _pageController,
        itemCount: items.length,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        itemBuilder: (context, index) {
          final item = items[index];
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(gradient: item.gradient),
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: screenHeight * 0.78,
                  child: Image.asset(
                    item.image,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                ),

                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: screenHeight * 0.78,
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient:
                            item.gradient ??
                            const LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Color(0xFF121312)],
                            ),
                      ),
                    ),
                  ),
                ),

                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
                    decoration: const BoxDecoration(
                      color: Color(0xFF121312),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(32),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          item.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (item.description != null) ...[
                          const SizedBox(height: 12),
                          Text(
                            item.description!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                              height: 1.4,
                            ),
                          ),
                        ],
                        const SizedBox(height: 20),
                        OnboardingButtons(
                          text: isLastPage ? 'Finish' : 'Next',
                          showBack: _currentIndex > 0,
                          onPrimaryPressed: _onNext,
                          onBackPressed: _onBack,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
