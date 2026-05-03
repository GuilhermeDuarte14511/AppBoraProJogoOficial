import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';

class NextGameCard extends StatelessWidget {
  const NextGameCard({
    required this.title,
    required this.local,
    required this.date,
    required this.confirmados,
    required this.limiteJogadores,
    required this.presencaConfirmada,
    required this.onConfirm,
    required this.onCancel,
    super.key,
  });

  final String title;
  final String local;
  final String date;
  final int confirmados;
  final int limiteJogadores;
  final bool presencaConfirmada;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(AppRadius.xxl),
        border: Border.all(color: AppColors.borderSubtle),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryNeon.withValues(alpha: .22),
            blurRadius: 26,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: 12,
            ),
            color: AppColors.surfaceInput.withValues(alpha: .58),
            child: Row(
              children: [
                const Icon(
                  Icons.timer_outlined,
                  color: AppColors.warning,
                  size: 22,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    'PRÓXIMO JOGO',
                    style: AppTypography.badge.copyWith(
                      color: AppColors.textPrimary,
                      fontSize: 14,
                      letterSpacing: 1.6,
                    ),
                  ),
                ),
                _StatusPill(confirmed: presencaConfirmada),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.titleLarge.copyWith(
                    color: AppColors.primaryNeon,
                    fontSize: 30,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: 10,
                  runSpacing: 6,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    _Meta(icon: Icons.location_on_outlined, text: local),
                    Text(
                      '•',
                      style: AppTypography.body.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    _Meta(icon: Icons.calendar_today_outlined, text: date),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    border: Border.all(
                      color: AppColors.borderSubtle.withValues(alpha: .8),
                    ),
                    color: AppColors.backgroundDark.withValues(alpha: .24),
                  ),
                  child: Row(
                    children: [
                      const _AvatarStack(),
                      const Spacer(),
                      Text(
                        '$confirmados/$limiteJogadores Confirmados',
                        style: AppTypography.titleMedium.copyWith(
                          color: AppColors.textPrimary,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: AppButton(
                        label: 'Vou jogar',
                        icon: Icons.check_circle_outline,
                        height: 58,
                        uppercase: false,
                        onPressed: onConfirm,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: AppButton(
                        label: 'Não vou',
                        icon: Icons.cancel_outlined,
                        isSecondary: true,
                        height: 58,
                        uppercase: false,
                        onPressed: onCancel,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.confirmed});

  final bool confirmed;

  @override
  Widget build(BuildContext context) {
    final text = confirmed ? 'Presença confirmada' : 'Presença não confirmada';
    final color = confirmed ? AppColors.primaryNeon : const Color(0xFFFFB4AB);
    return Flexible(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: color.withValues(alpha: .16),
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Text(
          text,
          overflow: TextOverflow.ellipsis,
          style: AppTypography.badge.copyWith(color: color, fontSize: 13),
        ),
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppColors.textSecondary, size: 20),
        const SizedBox(width: 7),
        Text(
          text,
          style: AppTypography.body.copyWith(
            color: AppColors.textSecondary,
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}

class _AvatarStack extends StatelessWidget {
  const _AvatarStack();

  @override
  Widget build(BuildContext context) {
    final colors = [AppColors.gold, AppColors.info, AppColors.legendaryBlack];
    return SizedBox(
      width: 106,
      height: 34,
      child: Stack(
        children: [
          for (var index = 0; index < 3; index++)
            Positioned(
              left: index * 22,
              child: CircleAvatar(
                radius: 17,
                backgroundColor: AppColors.surfaceDark,
                child: CircleAvatar(
                  radius: 14,
                  backgroundColor: colors[index].withValues(alpha: .45),
                ),
              ),
            ),
          Positioned(
            left: 66,
            child: CircleAvatar(
              radius: 17,
              backgroundColor: AppColors.surfaceDark,
              child: Text(
                '+9',
                style: AppTypography.badge.copyWith(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
