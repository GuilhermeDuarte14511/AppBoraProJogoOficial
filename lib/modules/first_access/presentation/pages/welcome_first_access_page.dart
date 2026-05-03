import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';

class WelcomeFirstAccessPage extends StatelessWidget {
  const WelcomeFirstAccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 28),
          child: Column(
            children: [
              const Spacer(),
              AppCard(
                padding: const EdgeInsets.all(28),
                gradient: const LinearGradient(
                  colors: [AppColors.surfaceDark, AppColors.purpleDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryNeon.withValues(alpha: .12),
                    blurRadius: 40,
                    offset: const Offset(0, 18),
                  ),
                ],
                child: Column(
                  children: [
                    Container(
                      width: 124,
                      height: 168,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: AppColors.primaryNeon.withValues(alpha: .6),
                        ),
                        color: AppColors.backgroundDark.withValues(alpha: .64),
                      ),
                      child: const Icon(
                        Icons.person_search,
                        color: AppColors.primaryNeon,
                        size: 68,
                      ),
                    ),
                    const SizedBox(height: 28),
                    Text(
                      'Bem-vindo ao Bora Jogo!',
                      textAlign: TextAlign.center,
                      style: AppTypography.titleLarge.copyWith(
                        color: AppColors.textPrimary,
                        fontSize: 32,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Agora vamos montar sua identidade em campo. Preencha seu perfil, configure suas skills e revele sua primeira cartinha.',
                      textAlign: TextAlign.center,
                      style: AppTypography.body.copyWith(
                        color: AppColors.textSecondary,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              AppButton(
                label: 'Começar meu perfil',
                icon: Icons.arrow_forward,
                uppercase: false,
                height: 64,
                onPressed: () => context.go('/first-access/basic-profile'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
