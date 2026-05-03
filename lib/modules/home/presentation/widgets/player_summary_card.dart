import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';

class PlayerSummaryCard extends StatelessWidget {
  const PlayerSummaryCard({
    required this.overall,
    required this.posicao,
    required this.gols,
    required this.jogos,
    required this.assistencias,
    super.key,
  });

  final int overall;
  final String posicao;
  final int gols;
  final int jogos;
  final int assistencias;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFF172033), Color(0xFF101928), Color(0xFF1E2C22)],
        ),
        borderRadius: BorderRadius.circular(AppRadius.xxl),
        border: Border.all(color: AppColors.borderSubtle),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryNeon.withValues(alpha: .14),
            blurRadius: 18,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          _MiniCard(overall: overall, posicao: posicao),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _Stat(value: gols.toString(), label: 'GOLS'),
                const _Divider(),
                _Stat(value: jogos.toString(), label: 'JOGOS'),
                const _Divider(),
                _Stat(value: assistencias.toString(), label: 'ASSISTS'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniCard extends StatelessWidget {
  const _MiniCard({required this.overall, required this.posicao});

  final int overall;
  final String posicao;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 86,
      height: 106,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.surfaceInput.withValues(alpha: .78),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$overall',
                style: AppTypography.badge.copyWith(
                  color: AppColors.primaryNeon,
                  fontSize: 15,
                ),
              ),
              Text(
                posicao,
                style: AppTypography.badge.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const RadialGradient(
                colors: [Color(0xFF202D28), Color(0xFF050807)],
              ),
              border: Border.all(color: AppColors.primaryNeon),
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Column(
        children: [
          Text(
            value,
            style: AppTypography.titleLarge.copyWith(
              color: AppColors.textPrimary,
              fontSize: 30,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: AppTypography.badge.copyWith(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 44,
      color: AppColors.borderSubtle.withValues(alpha: .7),
    );
  }
}
