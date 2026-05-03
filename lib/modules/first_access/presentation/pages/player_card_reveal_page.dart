import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../providers/first_access_controller.dart';
import '../widgets/player_card_reveal.dart';

class PlayerCardRevealPage extends ConsumerStatefulWidget {
  const PlayerCardRevealPage({super.key});

  @override
  ConsumerState<PlayerCardRevealPage> createState() =>
      _PlayerCardRevealPageState();
}

class _PlayerCardRevealPageState extends ConsumerState<PlayerCardRevealPage> {
  bool _revealed = false;

  @override
  void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) setState(() => _revealed = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(firstAccessControllerProvider);
    final controller = ref.read(firstAccessControllerProvider.notifier);
    final cartinha = state.cartinha;

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(0, -.18),
                    radius: 1,
                    colors: [
                      AppColors.primaryNeon.withValues(alpha: .18),
                      AppColors.purpleDark.withValues(alpha: .28),
                      AppColors.backgroundDark,
                    ],
                  ),
                ),
              ),
            ),
            ListView(
              padding: const EdgeInsets.fromLTRB(20, 42, 20, 28),
              children: [
                Text(
                  _revealed
                      ? 'Sua primeira cartinha está pronta!'
                      : 'Preparando sua cartinha...',
                  textAlign: TextAlign.center,
                  style: AppTypography.titleLarge.copyWith(
                    color: AppColors.textPrimary,
                    fontSize: 30,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  _revealed
                      ? 'Overall calculado'
                      : 'Calculando overall • Analisando posição • Montando identidade em campo',
                  textAlign: TextAlign.center,
                  style: AppTypography.body.copyWith(
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 36),
                if (!_revealed || cartinha == null)
                  const Center(
                    child: SizedBox(
                      width: 110,
                      height: 110,
                      child: CircularProgressIndicator(
                        color: AppColors.primaryNeon,
                        strokeWidth: 8,
                      ),
                    ),
                  )
                else
                  PlayerCardReveal(cartinha: cartinha),
                const SizedBox(height: 34),
                if (_revealed && cartinha != null) ...[
                  AppButton(
                    label: 'Ver minha cartinha',
                    isSecondary: true,
                    onPressed: () {},
                  ),
                  const SizedBox(height: 12),
                  AppButton(
                    label: 'Ir para Home',
                    onPressed: () async {
                      final ok = await controller.completeFirstAccess();
                      if (ok && context.mounted) context.go('/home');
                    },
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
