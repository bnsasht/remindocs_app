import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remindocs_app/widgets/onboarding_controls_widget.dart';
import 'onboarding_third_page.dart';

class OnboardingSecondPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDF3FE),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 0, 28, 32),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 220,
                      height: 220,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.notifications_active_outlined,
                        size: 100,
                        color: Color(0xFF2563EB),
                      ),
                    ),
                    const SizedBox(height: 48),
                    const Text(
                      'Never miss a bill\nor a deadline',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF172338),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Track your electricity, water and internet bills and get a reminder before each one is due.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.4,
                        color: Color(0xFF2B3A55),
                      ),
                    ),
                  ],
                ),
              ),
              OnboardingControlsWidget(
                currentIndex: 1,
                onNext: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OnboardingThirdPage(),
                    ),
                  );
                },
                onSkip: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OnboardingThirdPage(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}