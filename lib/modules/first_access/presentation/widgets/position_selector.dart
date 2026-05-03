import 'package:flutter/material.dart';

import '../../../../core/enums/posicao_jogador_enum.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

class PositionSelector extends StatelessWidget {
  const PositionSelector({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final PosicaoJogadorEnum selected;
  final ValueChanged<PosicaoJogadorEnum> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: PosicaoJogadorEnum.values.map((position) {
        final active = selected == position;
        return ChoiceChip(
          selected: active,
          label: Text(position.label.toUpperCase()),
          onSelected: (_) => onSelected(position),
          selectedColor: AppColors.primaryNeon,
          backgroundColor: AppColors.surfaceDarkAlt,
          side: BorderSide(
            color: active ? AppColors.primaryNeon : AppColors.borderSubtle,
          ),
          labelStyle: AppTypography.badge.copyWith(
            color: active
                ? AppColors.primaryNeonDarkText
                : AppColors.textPrimary,
            fontSize: 12,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 12),
        );
      }).toList(),
    );
  }
}
