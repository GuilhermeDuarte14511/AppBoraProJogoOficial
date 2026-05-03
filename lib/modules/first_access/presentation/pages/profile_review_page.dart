import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/enums/nivel_carta_enum.dart';
import '../../../../core/enums/nivel_tecnico_enum.dart';
import '../../../../core/enums/pe_dominante_enum.dart';
import '../../../../core/enums/posicao_jogador_enum.dart';
import '../../../../core/enums/skill_jogador_enum.dart';
import '../../../../core/enums/tipo_jogador_enum.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../providers/first_access_controller.dart';
import '../widgets/player_card_preview.dart';
import '../widgets/profile_step_header.dart';

class ProfileReviewPage extends ConsumerWidget {
  const ProfileReviewPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(firstAccessControllerProvider);
    final controller = ref.read(firstAccessControllerProvider.notifier);
    final perfil = state.perfilEsportivo;
    final tecnico = state.perfilTecnico;
    final skills = state.skills;
    final isGoleiro = perfil?.posicaoPrincipal == PosicaoJogadorEnum.goleiro;
    final skillMap = skills == null
        ? <SkillJogadorEnum, int>{}
        : isGoleiro
        ? skills.skillsGoleiro.map((key, value) => MapEntry(key, value.value))
        : skills.skillsLinha.map((key, value) => MapEntry(key, value.value));

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: AppButton(
            label: 'Gerar minha cartinha',
            icon: Icons.auto_awesome,
            isLoading: state.isLoading,
            onPressed: () async {
              final ok = await controller.generatePlayerCard();
              if (ok && context.mounted) {
                context.go('/first-access/card-reveal');
              }
            },
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          children: [
            ProfileStepHeader(
              currentStep: 4,
              title: 'Revise sua escalação',
              subtitle:
                  'Confira seus dados antes de revelar sua primeira cartinha.',
              onBack: () => context.go('/first-access/skills'),
            ),
            const SizedBox(height: 28),
            Center(
              child: PlayerCardPreview(
                name: perfil?.nomeCartinha ?? 'Craque',
                position:
                    perfil?.posicaoPrincipal ?? PosicaoJogadorEnum.atacante,
                overall: skills?.overall.value ?? 0,
                level: skills?.nivelCarta ?? NivelCartaEnum.bronze,
                skills: skillMap,
              ),
            ),
            const SizedBox(height: 28),
            AppCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _InfoLine('Nome', perfil?.nomeExibicao ?? '-'),
                  _InfoLine('Apelido', perfil?.apelido ?? '-'),
                  _InfoLine('Cidade', perfil?.cidade ?? '-'),
                  _InfoLine('Posição', perfil?.posicaoPrincipal.label ?? '-'),
                  _InfoLine('Pé dominante', perfil?.peDominante.label ?? '-'),
                  _InfoLine('Camisa', perfil?.numeroCamisa?.toString() ?? '-'),
                  _InfoLine(
                    'Nível técnico',
                    tecnico?.nivelTecnico.label ?? '-',
                  ),
                  _InfoLine('Tipo', tecnico?.tipoJogador.label ?? '-'),
                  _InfoLine(
                    'Overall previsto',
                    '${skills?.overall.value ?? 0}',
                  ),
                  _InfoLine('Nível da carta', skills?.nivelCarta.label ?? '-'),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: AppButton(
                    label: 'Editar dados',
                    isSecondary: true,
                    height: 54,
                    onPressed: () => context.go('/first-access/basic-profile'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AppButton(
                    label: 'Editar skills',
                    isSecondary: true,
                    height: 54,
                    onPressed: () => context.go('/first-access/skills'),
                  ),
                ),
              ],
            ),
            if (state.errorMessage != null) ...[
              const SizedBox(height: 16),
              Text(
                state.errorMessage!,
                style: AppTypography.caption.copyWith(color: AppColors.danger),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _InfoLine extends StatelessWidget {
  const _InfoLine(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: AppTypography.caption.copyWith(color: AppColors.textMuted),
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: AppTypography.body.copyWith(color: AppColors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
