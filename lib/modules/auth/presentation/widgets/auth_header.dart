import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({
    required this.subtitle,
    this.showLogoIcon = true,
    super.key,
  });

  final String subtitle;
  final bool showLogoIcon;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (showLogoIcon) ...[
          Container(
            width: 82,
            height: 82,
            decoration: BoxDecoration(
              color: AppColors.surfaceDarkAlt,
              borderRadius: BorderRadius.circular(AppRadius.xxl),
              border: Border.all(color: AppColors.borderNeonSubtle),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .24),
                  blurRadius: 22,
                  offset: const Offset(0, 14),
                ),
              ],
            ),
            child: const Icon(
              Icons.sports_soccer,
              color: AppColors.primaryNeon,
              size: 42,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            'BORA JOGO',
            textAlign: TextAlign.center,
            style: AppTypography.brand.copyWith(
              color: AppColors.primaryNeon,
              fontSize: 48,
              shadows: const [
                Shadow(
                  color: Colors.black54,
                  offset: Offset(0, 4),
                  blurRadius: 2,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: AppTypography.body.copyWith(
            color: AppColors.textSecondary,
            fontSize: 20,
            height: 1.35,
          ),
        ),
      ],
    );
  }
}
