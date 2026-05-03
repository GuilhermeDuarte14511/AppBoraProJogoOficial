import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

class AuthFooterLink extends StatelessWidget {
  const AuthFooterLink({
    required this.text,
    required this.linkText,
    required this.onTap,
    super.key,
  });

  final String text;
  final String linkText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          text,
          style: AppTypography.body.copyWith(
            color: AppColors.textSecondary,
            fontSize: 17,
          ),
        ),
        TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 6),
          ),
          child: Text(
            linkText,
            style: AppTypography.titleMedium.copyWith(
              color: AppColors.primaryNeon,
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }
}
