import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:remindocs_app/constants/app_colors.dart';

class OnboardingControlsWidget extends StatelessWidget {
  const new({
    super.key,
    required this.currentIndex,
    required this.onNext,
    required this.onSkip,
  });

  final int currentIndex;
  final VoidCallback? onNext;
  final VoidCallback? onSkip;

  Widget _dot(int index) {
    final bool active = currentIndex == index;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: active ? 24 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: active ? AppColors.primaryBlue : AppColors.dotInactive,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: onSkip,
          child: const Text(
            'Skip',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.greyText,
            ),
          ),
        ),
        Row(children: [_dot(0), _dot(1), _dot(2)]),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryBlue,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          onPressed: onNext,
          child: const Text('Next', style: TextStyle(fontSize: 16)),
        ),
      ],
    );
  }
}