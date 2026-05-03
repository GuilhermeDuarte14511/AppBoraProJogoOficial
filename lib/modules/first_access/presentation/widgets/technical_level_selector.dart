import 'package:flutter/material.dart';

import '../../../../core/enums/nivel_tecnico_enum.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_card.dart';

class TechnicalLevelSelector extends StatelessWidget {
  const TechnicalLevelSelector({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final NivelTecnicoEnum selected;
  final ValueChanged<NivelTecnicoEnum> onSelected;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(22),
      gradient: const LinearGradient(
        colors: [AppColors.surfaceDark, Color(0xFF141C2E)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Seu Nível',
                  style: AppTypography.titleMedium.copyWith(
                    color: AppColors.textPrimary,
                    fontSize: 24,
                  ),
                ),
              ),
              _Badge(label: selected.label),
            ],
          ),
          Slider(
            value: selected.index.toDouble(),
            min: 0,
            max: (NivelTecnicoEnum.values.length - 1).toDouble(),
            divisions: NivelTecnicoEnum.values.length - 1,
            activeColor: AppColors.primaryNeon,
            inactiveColor: AppColors.surfaceInput,
            onChanged: (value) =>
                onSelected(NivelTecnicoEnum.values[value.round()]),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: NivelTecnicoEnum.values
                .map(
                  (level) => Flexible(
                    child: Text(
                      level.shortLabel,
                      textAlign: TextAlign.center,
                      style: AppTypography.badge.copyWith(
                        color: selected == level
                            ? AppColors.primaryNeon
                            : AppColors.textMuted,
                        fontSize: 10,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 14),
          Text(
            selected.description,
            style: AppTypography.caption.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.primaryNeon.withValues(alpha: .55)),
      ),
      child: Text(
        label,
        style: AppTypography.badge.copyWith(color: AppColors.primaryNeon),
      ),
    );
  }
}
