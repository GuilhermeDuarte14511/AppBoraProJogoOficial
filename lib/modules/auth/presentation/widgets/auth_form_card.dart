import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';

class AuthFormCard extends StatelessWidget {
  const AuthFormCard({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surfaceDark.withValues(alpha: .92),
        borderRadius: BorderRadius.circular(AppRadius.xxl),
        border: Border.all(
          color: AppColors.borderSubtle.withValues(alpha: .75),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .45),
            blurRadius: 34,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          const Positioned(left: 0, right: 0, top: 0, child: _NeonTopLine()),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              44,
              AppSpacing.lg,
              AppSpacing.lg,
            ),
            child: child,
          ),
        ],
      ),
    );
  }
}

class _NeonTopLine extends StatelessWidget {
  const _NeonTopLine();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 2,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.transparent,
            AppColors.primaryNeon,
            Colors.transparent,
          ],
        ),
      ),
    );
  }
}
