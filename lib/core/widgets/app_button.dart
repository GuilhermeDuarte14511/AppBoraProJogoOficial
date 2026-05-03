import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_typography.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    required this.label,
    this.onPressed,
    this.icon,
    this.isSecondary = false,
    this.isLoading = false,
    this.fullWidth = true,
    this.height = 56,
    this.uppercase = true,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isSecondary;
  final bool isLoading;
  final bool fullWidth;
  final double height;
  final bool uppercase;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null && !isLoading;
    final foreground = isSecondary
        ? AppColors.textPrimary
        : AppColors.primaryNeonDarkText;
    final child = AnimatedSwitcher(
      duration: const Duration(milliseconds: 160),
      child: isLoading
          ? SizedBox(
              key: const ValueKey('loading'),
              width: 22,
              height: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2.4,
                color: foreground,
              ),
            )
          : _ButtonContent(
              label: label,
              icon: icon,
              color: foreground,
              uppercase: uppercase,
            ),
    );

    return SizedBox(
      width: fullWidth ? double.infinity : null,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          boxShadow: isSecondary || !enabled
              ? null
              : [
                  BoxShadow(
                    color: AppColors.primaryNeon.withValues(alpha: .22),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
        ),
        child: isSecondary
            ? OutlinedButton(
                onPressed: enabled ? onPressed : null,
                style: OutlinedButton.styleFrom(
                  foregroundColor: foreground,
                  side: BorderSide(
                    color: enabled
                        ? AppColors.borderSubtle
                        : AppColors.borderSubtle.withValues(alpha: .45),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.xl),
                  ),
                  backgroundColor: AppColors.purpleDark.withValues(alpha: .45),
                ),
                child: child,
              )
            : FilledButton(
                onPressed: enabled ? onPressed : null,
                style: FilledButton.styleFrom(
                  backgroundColor: enabled
                      ? AppColors.primaryNeon
                      : AppColors.surfaceInput,
                  foregroundColor: foreground,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.xl),
                  ),
                  textStyle: AppTypography.badge.copyWith(
                    fontSize: 14,
                    letterSpacing: 3,
                  ),
                ),
                child: child,
              ),
      ),
    );
  }
}

class _ButtonContent extends StatelessWidget {
  const _ButtonContent({
    required this.label,
    required this.icon,
    required this.color,
    required this.uppercase,
  });

  final String label;
  final IconData? icon;
  final Color color;
  final bool uppercase;

  @override
  Widget build(BuildContext context) {
    final text = Text(
      uppercase ? label.toUpperCase() : label,
      overflow: TextOverflow.ellipsis,
      style: AppTypography.badge.copyWith(
        color: color,
        fontSize: uppercase ? 14 : 20,
        letterSpacing: uppercase ? 3 : 0,
      ),
    );

    if (icon == null) return text;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 22, color: color),
        const SizedBox(width: 10),
        Flexible(child: text),
      ],
    );
  }
}
