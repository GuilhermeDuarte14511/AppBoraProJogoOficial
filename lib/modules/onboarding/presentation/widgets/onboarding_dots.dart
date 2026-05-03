import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class OnboardingDots extends StatelessWidget {
  const OnboardingDots({
    required this.currentIndex,
    required this.total,
    super.key,
  });

  final int currentIndex;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (index) {
        final active = currentIndex == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          margin: const EdgeInsets.symmetric(horizontal: 6),
          width: active ? 58 : 14,
          height: 10,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            color: active
                ? AppColors.primaryNeon
                : AppColors.surfaceInput.withValues(alpha: .8),
            boxShadow: active
                ? [
                    BoxShadow(
                      color: AppColors.primaryNeon.withValues(alpha: .35),
                      blurRadius: 18,
                    ),
                  ]
                : null,
          ),
        );
      }),
    );
  }
}
