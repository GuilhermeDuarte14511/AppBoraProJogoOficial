import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

class PlayerOverallBadge extends StatelessWidget {
  const PlayerOverallBadge({required this.overall, super.key});

  final int overall;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF090E1F),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.primaryGreen.withValues(alpha: .35)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('OVR', style: AppTypography.badge.copyWith(color: AppColors.textSecondaryDark)),
          Text('$overall', style: AppTypography.titleMedium.copyWith(color: AppColors.primaryGreen)),
        ],
      ),
    );
  }
}
