import 'package:flutter/material.dart';

import '../../../../core/enums/nivel_carta_enum.dart';
import '../../../../core/enums/posicao_jogador_enum.dart';
import '../../../../core/enums/skill_jogador_enum.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_typography.dart';

class PlayerCardPreview extends StatelessWidget {
  const PlayerCardPreview({
    required this.name,
    required this.position,
    required this.overall,
    required this.level,
    required this.skills,
    this.large = false,
    super.key,
  });

  final String name;
  final PosicaoJogadorEnum position;
  final int overall;
  final NivelCartaEnum level;
  final Map<SkillJogadorEnum, int> skills;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final color = _levelColor(level);
    return Container(
      width: large ? double.infinity : 230,
      padding: EdgeInsets.all(large ? 22 : 18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withValues(alpha: .98),
            color.withValues(alpha: .72),
            AppColors.surfaceDark,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: color.withValues(alpha: .9), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: .18),
            blurRadius: 32,
            offset: const Offset(0, 18),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                position.abbreviation,
                style: AppTypography.titleMedium.copyWith(
                  color: AppColors.primaryNeonDarkText,
                  fontSize: large ? 26 : 20,
                ),
              ),
              const Spacer(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '$overall',
                    style: AppTypography.titleLarge.copyWith(
                      color: AppColors.primaryNeonDarkText,
                      fontSize: large ? 58 : 42,
                      height: .9,
                    ),
                  ),
                  Text(
                    'OVR',
                    style: AppTypography.badge.copyWith(
                      color: AppColors.primaryNeonDarkText,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: large ? 24 : 16),
          CircleAvatar(
            radius: large ? 70 : 52,
            backgroundColor: AppColors.backgroundDark,
            child: Icon(Icons.person, color: color, size: large ? 82 : 58),
          ),
          SizedBox(height: large ? 22 : 16),
          Text(
            name.toUpperCase(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.titleMedium.copyWith(
              color: AppColors.textPrimary,
              fontSize: large ? 30 : 20,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            level.label.toUpperCase(),
            style: AppTypography.badge.copyWith(
              color: AppColors.primaryNeon,
              letterSpacing: 3,
            ),
          ),
          const Divider(height: 28, color: AppColors.borderSubtle),
          Wrap(
            spacing: large ? 22 : 14,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: skills.entries.take(6).map((entry) {
              return SizedBox(
                width: large ? 76 : 54,
                child: Column(
                  children: [
                    Text(
                      entry.key.abbreviation,
                      style: AppTypography.caption.copyWith(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      '${entry.value}',
                      style: AppTypography.badge.copyWith(
                        color: AppColors.primaryNeon,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Color _levelColor(NivelCartaEnum level) => switch (level) {
    NivelCartaEnum.bronze => AppColors.bronze,
    NivelCartaEnum.prata => AppColors.silver,
    NivelCartaEnum.ouro => AppColors.gold,
    NivelCartaEnum.especial => AppColors.primaryNeon,
    NivelCartaEnum.lendario => AppColors.primaryNeonSoft,
  };
}
