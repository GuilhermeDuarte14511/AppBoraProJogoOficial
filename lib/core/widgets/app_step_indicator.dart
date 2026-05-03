import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppStepIndicator extends StatelessWidget {
  const AppStepIndicator({
    required this.currentStep,
    required this.totalSteps,
    this.label,
    super.key,
  });

  final int currentStep;
  final int totalSteps;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
        ],
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(totalSteps, (index) {
            final active = index < currentStep;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: active ? 54 : 32,
              height: 7,
              decoration: BoxDecoration(
                color: active
                    ? AppColors.primaryNeon
                    : AppColors.surfaceInput.withValues(alpha: .72),
                borderRadius: BorderRadius.circular(999),
                boxShadow: active
                    ? [
                        BoxShadow(
                          color: AppColors.primaryNeon.withValues(alpha: .35),
                          blurRadius: 12,
                        ),
                      ]
                    : null,
              ),
            );
          }),
        ),
      ],
    );
  }
}
