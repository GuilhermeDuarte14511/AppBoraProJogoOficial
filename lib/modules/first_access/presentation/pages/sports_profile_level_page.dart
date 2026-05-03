import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/enums/nivel_tecnico_enum.dart';
import '../../../../core/enums/tipo_jogador_enum.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../providers/first_access_controller.dart';
import '../widgets/player_type_selector.dart';
import '../widgets/profile_step_header.dart';
import '../widgets/technical_level_selector.dart';

class SportsProfileLevelPage extends ConsumerStatefulWidget {
  const SportsProfileLevelPage({super.key});

  @override
  ConsumerState<SportsProfileLevelPage> createState() =>
      _SportsProfileLevelPageState();
}

class _SportsProfileLevelPageState
    extends ConsumerState<SportsProfileLevelPage> {
  NivelTecnicoEnum _level = NivelTecnicoEnum.bom;
  TipoJogadorEnum _type = TipoJogadorEnum.avulso;
  final Set<String> _styles = {};

  @override
  void initState() {
    super.initState();
    final perfil = ref.read(firstAccessControllerProvider).perfilTecnico;
    _level = perfil?.nivelTecnico ?? NivelTecnicoEnum.bom;
    _type = perfil?.tipoJogador ?? TipoJogadorEnum.avulso;
    _styles.addAll(perfil?.estilosDeJogo ?? const []);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(firstAccessControllerProvider);
    final controller = ref.read(firstAccessControllerProvider.notifier);
    const styles = [
      'Finalizador',
      'Armador',
      'Marcador',
      'Velocista',
      'Goleiro raiz',
      'Coringa',
    ];

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: AppButton(
            label: 'Continuar para Skills',
            icon: Icons.arrow_forward,
            uppercase: false,
            isLoading: state.isLoading,
            onPressed: () async {
              final ok = await controller.saveTechnicalProfile(
                nivelTecnico: _level,
                tipoJogador: _type,
                estilosDeJogo: _styles.toList(),
              );
              if (ok && context.mounted) context.go('/first-access/skills');
            },
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          children: [
            ProfileStepHeader(
              currentStep: 2,
              title: 'Qual é o seu nível?',
              subtitle:
                  'Isso ajuda a equilibrar os times e montar sua cartinha inicial.',
              onBack: () => context.go('/first-access/basic-profile'),
            ),
            const SizedBox(height: 34),
            TechnicalLevelSelector(
              selected: _level,
              onSelected: (value) => setState(() => _level = value),
            ),
            const SizedBox(height: 34),
            Text(
              'Tipo de Jogador',
              style: AppTypography.titleMedium.copyWith(
                color: AppColors.textPrimary,
                fontSize: 26,
              ),
            ),
            const SizedBox(height: 16),
            PlayerTypeSelector(
              selected: _type,
              onSelected: (value) => setState(() => _type = value),
            ),
            const SizedBox(height: 20),
            Text(
              'Estilo de jogo',
              style: AppTypography.titleMedium.copyWith(
                color: AppColors.textPrimary,
                fontSize: 22,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: styles.map((style) {
                final active = _styles.contains(style);
                return FilterChip(
                  label: Text(style),
                  selected: active,
                  onSelected: (selected) {
                    setState(() {
                      selected ? _styles.add(style) : _styles.remove(style);
                    });
                  },
                  selectedColor: AppColors.primaryNeon,
                  backgroundColor: AppColors.surfaceDark,
                  labelStyle: TextStyle(
                    color: active
                        ? AppColors.primaryNeonDarkText
                        : AppColors.textPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
