import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/enums/nivel_carta_enum.dart';
import '../../../../core/enums/posicao_jogador_enum.dart';
import '../../../../core/enums/skill_jogador_enum.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../providers/first_access_controller.dart';
import '../widgets/player_card_preview.dart';
import '../widgets/profile_step_header.dart';
import '../widgets/skill_slider.dart';

class SetupSkillsPage extends ConsumerWidget {
  const SetupSkillsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(firstAccessControllerProvider);
    final controller = ref.read(firstAccessControllerProvider.notifier);
    final perfil = state.perfilEsportivo;
    final skills = state.skills;
    final isGoleiro = perfil?.posicaoPrincipal == PosicaoJogadorEnum.goleiro;
    final skillMap = skills == null
        ? <SkillJogadorEnum, int>{}
        : isGoleiro
        ? skills.skillsGoleiro.map((key, value) => MapEntry(key, value.value))
        : skills.skillsLinha.map((key, value) => MapEntry(key, value.value));
    final visibleSkills = isGoleiro
        ? [
            SkillJogadorEnum.reflexo,
            SkillJogadorEnum.posicionamento,
            SkillJogadorEnum.saidaBola,
            SkillJogadorEnum.passe,
            SkillJogadorEnum.agilidade,
            SkillJogadorEnum.fisico,
          ]
        : [
            SkillJogadorEnum.ritmo,
            SkillJogadorEnum.finalizacao,
            SkillJogadorEnum.passe,
            SkillJogadorEnum.drible,
            SkillJogadorEnum.defesa,
            SkillJogadorEnum.fisico,
          ];

    if (skills == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref
            .read(firstAccessControllerProvider.notifier)
            .generateSuggestedSkills();
      });
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: AppButton(
            label: 'Continuar',
            isLoading: state.isLoading,
            onPressed: () async {
              final ok = await controller.saveSkills();
              if (ok && context.mounted) context.go('/first-access/review');
            },
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          children: [
            ProfileStepHeader(
              currentStep: 3,
              title: 'Monte suas skills',
              subtitle:
                  'Ajuste seus atributos iniciais. Eles poderão evoluir com seus jogos.',
              onBack: () => context.go('/first-access/level'),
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
            const SizedBox(height: 32),
            for (final skill in visibleSkills)
              SkillSlider(
                skill: skill,
                value: skillMap[skill] ?? 0,
                onChanged: (value) => controller.updateSkill(skill, value),
              ),
            if (state.errorMessage != null)
              Text(
                state.errorMessage!,
                style: AppTypography.caption.copyWith(color: AppColors.danger),
              ),
          ],
        ),
      ),
    );
  }
}
