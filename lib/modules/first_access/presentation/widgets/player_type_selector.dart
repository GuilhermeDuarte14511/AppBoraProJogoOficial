import 'package:flutter/material.dart';

import '../../../../core/enums/tipo_jogador_enum.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';

class PlayerTypeSelector extends StatelessWidget {
  const PlayerTypeSelector({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final TipoJogadorEnum selected;
  final ValueChanged<TipoJogadorEnum> onSelected;

  @override
  Widget build(BuildContext context) {
    final icons = {
      TipoJogadorEnum.mensalista: Icons.calendar_month_outlined,
      TipoJogadorEnum.avulso: Icons.sports_soccer,
      TipoJogadorEnum.organizador: Icons.key_outlined,
    };
    return Column(
      children: TipoJogadorEnum.values.map((type) {
        final active = selected == type;
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => onSelected(type),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.surfaceDark.withValues(alpha: .92),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: active
                      ? AppColors.primaryNeon
                      : AppColors.borderSubtle,
                  width: active ? 2 : 1,
                ),
                boxShadow: active
                    ? [
                        BoxShadow(
                          color: AppColors.primaryNeon.withValues(alpha: .14),
                          blurRadius: 22,
                        ),
                      ]
                    : null,
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: active
                        ? AppColors.primaryNeon.withValues(alpha: .18)
                        : AppColors.surfaceInput,
                    foregroundColor: active
                        ? AppColors.primaryNeon
                        : AppColors.textSecondary,
                    child: Icon(icons[type]),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          type.label,
                          style: AppTypography.titleMedium.copyWith(
                            color: active
                                ? AppColors.primaryNeon
                                : AppColors.textPrimary,
                            fontSize: 20,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          type.description,
                          style: AppTypography.caption.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    active ? Icons.radio_button_checked : Icons.circle_outlined,
                    color: active ? AppColors.primaryNeon : AppColors.textMuted,
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
