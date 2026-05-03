import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_step_indicator.dart';

class ProfileStepHeader extends StatelessWidget {
  const ProfileStepHeader({
    required this.currentStep,
    required this.title,
    required this.subtitle,
    this.onBack,
    super.key,
  });

  final int currentStep;
  final String title;
  final String subtitle;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 58,
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (onBack != null)
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton.filled(
                    onPressed: onBack,
                    icon: const Icon(Icons.arrow_back),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.surfaceDark,
                      foregroundColor: AppColors.textPrimary,
                    ),
                  ),
                ),
              AppStepIndicator(
                currentStep: currentStep,
                totalSteps: 4,
                label: 'PASSO $currentStep DE 4',
              ),
            ],
          ),
        ),
        const SizedBox(height: 34),
        Text(
          title,
          textAlign: TextAlign.center,
          style: AppTypography.titleLarge.copyWith(
            color: AppColors.textPrimary,
            fontSize: 34,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: AppTypography.body.copyWith(
            color: AppColors.textSecondary,
            fontSize: 18,
            height: 1.35,
          ),
        ),
      ],
    );
  }
}
