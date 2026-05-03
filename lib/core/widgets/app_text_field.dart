import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    required this.label,
    this.placeholder,
    this.icon,
    this.controller,
    this.onChanged,
    this.obscureText = false,
    this.keyboardType,
    this.errorText,
    this.showLabel = false,
    this.suffix,
    super.key,
  });

  final String label;
  final String? placeholder;
  final IconData? icon;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final bool obscureText;
  final TextInputType? keyboardType;
  final String? errorText;
  final bool showLabel;
  final Widget? suffix;

  @override
  Widget build(BuildContext context) {
    final field = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 64),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: AppTypography.body.copyWith(color: AppColors.textPrimary),
        decoration: InputDecoration(
          hintText: placeholder ?? label,
          errorText: errorText,
          prefixIcon: icon == null
              ? null
              : Icon(icon, color: AppColors.textSecondary, size: 28),
          suffixIcon: suffix,
          filled: true,
          fillColor: AppColors.surfaceInput.withValues(alpha: .82),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: 21,
          ),
          hintStyle: AppTypography.body.copyWith(
            color: AppColors.textMuted.withValues(alpha: .78),
          ),
          border: _border(AppColors.borderNeonSubtle.withValues(alpha: .55)),
          enabledBorder: _border(
            AppColors.borderNeonSubtle.withValues(alpha: .55),
          ),
          focusedBorder: _border(AppColors.primaryNeon, width: 2),
          errorBorder: _border(AppColors.danger),
          focusedErrorBorder: _border(AppColors.danger, width: 2),
        ),
      ),
    );

    if (!showLabel) return field;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.badge.copyWith(
            color: AppColors.textSecondary,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        field,
      ],
    );
  }

  static InputBorder _border(Color color, {double width = 1.4}) {
    return UnderlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.lg),
      borderSide: BorderSide(color: color, width: width),
    );
  }
}
