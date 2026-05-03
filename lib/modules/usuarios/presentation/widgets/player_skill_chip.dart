import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class PlayerSkillChip extends StatelessWidget {
  const PlayerSkillChip({required this.label, required this.value, super.key});

  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text('$label $value'),
      backgroundColor: AppColors.surfaceDarkHigh,
      side: BorderSide(color: AppColors.primaryGreen.withValues(alpha: .24)),
    );
  }
}
