import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/enums/pe_dominante_enum.dart';
import '../../../../core/enums/posicao_jogador_enum.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../providers/first_access_controller.dart';
import '../widgets/dominant_foot_selector.dart';
import '../widgets/position_selector.dart';
import '../widgets/profile_step_header.dart';

class SportsProfileBasicPage extends ConsumerStatefulWidget {
  const SportsProfileBasicPage({super.key});

  @override
  ConsumerState<SportsProfileBasicPage> createState() =>
      _SportsProfileBasicPageState();
}

class _SportsProfileBasicPageState
    extends ConsumerState<SportsProfileBasicPage> {
  late final TextEditingController _nameController;
  late final TextEditingController _nicknameController;
  late final TextEditingController _cityController;
  late final TextEditingController _shirtController;
  PosicaoJogadorEnum _position = PosicaoJogadorEnum.meia;
  PeDominanteEnum _foot = PeDominanteEnum.direito;

  @override
  void initState() {
    super.initState();
    final perfil = ref.read(firstAccessControllerProvider).perfilEsportivo;
    _nameController = TextEditingController(text: perfil?.nomeExibicao ?? '');
    _nicknameController = TextEditingController(text: perfil?.apelido ?? '');
    _cityController = TextEditingController(text: perfil?.cidade ?? '');
    _shirtController = TextEditingController(
      text: perfil?.numeroCamisa?.toString() ?? '10',
    );
    _position = perfil?.posicaoPrincipal ?? PosicaoJogadorEnum.meia;
    _foot = perfil?.peDominante ?? PeDominanteEnum.direito;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nicknameController.dispose();
    _cityController.dispose();
    _shirtController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(firstAccessControllerProvider);
    final controller = ref.read(firstAccessControllerProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: AppButton(
            label: 'Próximo passo',
            icon: Icons.arrow_forward,
            isLoading: state.isLoading,
            onPressed: () async {
              final ok = await controller.saveBasicProfile(
                nomeExibicao: _nameController.text,
                apelido: _nicknameController.text,
                cidade: _cityController.text,
                posicao: _position,
                peDominante: _foot,
                numeroCamisa: int.tryParse(_shirtController.text),
              );
              if (ok && context.mounted) context.go('/first-access/level');
            },
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          children: [
            ProfileStepHeader(
              currentStep: 1,
              title: 'Seu perfil em campo',
              subtitle:
                  'Conte para a galera quem é você dentro das quatro linhas.',
              onBack: () => context.go('/first-access/welcome'),
            ),
            const SizedBox(height: 32),
            const _PhotoPickerPlaceholder(),
            const SizedBox(height: 28),
            AppTextField(
              controller: _nameController,
              label: 'Nome de exibição',
              placeholder: 'Ex: Neymar Júnior',
              icon: Icons.badge_outlined,
              showLabel: true,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppTextField(
              controller: _nicknameController,
              label: 'Apelido',
              placeholder: 'Ex: J10, Lukinha, Paredão',
              icon: Icons.local_offer_outlined,
              showLabel: true,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppTextField(
              controller: _cityController,
              label: 'Cidade',
              placeholder: 'Sua cidade atual',
              icon: Icons.location_on_outlined,
              showLabel: true,
            ),
            const SizedBox(height: 34),
            Text(
              'Posição Principal',
              style: AppTypography.titleMedium.copyWith(
                color: AppColors.textPrimary,
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Onde você domina o jogo?',
              style: AppTypography.body.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 14),
            PositionSelector(
              selected: _position,
              onSelected: (value) => setState(() => _position = value),
            ),
            const SizedBox(height: 34),
            Text(
              'Pé Dominante',
              style: AppTypography.titleMedium.copyWith(
                color: AppColors.textPrimary,
                fontSize: 24,
              ),
            ),
            const SizedBox(height: 14),
            DominantFootSelector(
              selected: _foot,
              onSelected: (value) => setState(() => _foot = value),
            ),
            const SizedBox(height: 30),
            AppTextField(
              controller: _shirtController,
              label: 'Número da camisa',
              placeholder: '10',
              icon: Icons.numbers,
              showLabel: true,
              keyboardType: TextInputType.number,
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

class _PhotoPickerPlaceholder extends StatelessWidget {
  const _PhotoPickerPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          Container(
            width: 112,
            height: 112,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surfaceDarkAlt,
              border: Border.all(
                color: AppColors.borderNeonSubtle,
                style: BorderStyle.solid,
              ),
            ),
            child: const Icon(
              Icons.person_outline,
              color: AppColors.textMuted,
              size: 54,
            ),
          ),
          CircleAvatar(
            backgroundColor: AppColors.primaryNeon,
            foregroundColor: AppColors.primaryNeonDarkText,
            child: const Icon(Icons.add_a_photo_outlined, size: 20),
          ),
        ],
      ),
    );
  }
}
