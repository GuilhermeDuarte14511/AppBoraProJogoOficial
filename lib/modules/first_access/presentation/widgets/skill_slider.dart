import 'package:flutter/material.dart';

import '../../../../core/enums/skill_jogador_enum.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

class SkillSlider extends StatelessWidget {
  const SkillSlider({
    required this.skill,
    required this.value,
    required this.onChanged,
    super.key,
  });

  final SkillJogadorEnum skill;
  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  skill.label.toUpperCase(),
                  style: AppTypography.badge.copyWith(
                    color: AppColors.textPrimary,
                    fontSize: 17,
                    letterSpacing: 2,
                  ),
                ),
              ),
              Text(
                '$value',
                style: AppTypography.titleMedium.copyWith(
                  color: AppColors.primaryNeon,
                  fontSize: 24,
                ),
              ),
            ],
          ),
          Slider(
            value: value.toDouble(),
            min: 0,
            max: 99,
            activeColor: AppColors.primaryNeon,
            inactiveColor: AppColors.surfaceInput,
            onChanged: (value) => onChanged(value.round()),
          ),
        ],
      ),
    );
  }
}
