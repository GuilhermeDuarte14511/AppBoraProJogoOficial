import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_typography.dart';

enum AppSocialButtonType { google, apple }

class AppSocialButton extends StatelessWidget {
  const AppSocialButton({
    required this.type,
    required this.onPressed,
    this.isLoading = false,
    super.key,
  });

  final AppSocialButtonType type;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final label = switch (type) {
      AppSocialButtonType.google => 'Entrar com Google',
      AppSocialButtonType.apple => 'Entrar com Apple',
    };

    return SizedBox(
      width: double.infinity,
      height: 58,
      child: OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.textPrimary,
          backgroundColor: AppColors.purpleDark.withValues(alpha: .45),
          side: const BorderSide(color: AppColors.borderNeonSubtle),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            _SocialIcon(type: type),
            const SizedBox(width: 14),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.titleMedium.copyWith(fontSize: 16, color: AppColors.textPrimary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialIcon extends StatelessWidget {
  const _SocialIcon({required this.type});

  final AppSocialButtonType type;

  @override
  Widget build(BuildContext context) {
    if (type == AppSocialButtonType.apple) {
      return const Icon(Icons.apple, color: AppColors.textPrimary, size: 28);
    }

    return Text(
      'G',
      style: AppTypography.titleMedium.copyWith(
        color: const Color(0xFF4285F4),
        fontSize: 28,
        fontWeight: FontWeight.w900,
      ),
    );
  }
}
