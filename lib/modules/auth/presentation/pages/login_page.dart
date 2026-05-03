import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_social_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../first_access/presentation/providers/first_access_controller.dart';
import '../providers/login_controller.dart';
import '../widgets/auth_divider.dart';
import '../widgets/auth_footer_link.dart';
import '../widgets/auth_header.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(loginControllerProvider);
    final controller = ref.read(loginControllerProvider.notifier);

    return Scaffold(
      body: _AuthGradientBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(28, 36, 28, 28),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: Column(
                  children: [
                    const AuthHeader(
                      subtitle:
                          'Entre para gerenciar ou participar dos\nseus jogos',
                    ),
                    const SizedBox(height: 46),
                    AppTextField(
                      label: 'E-mail',
                      icon: Icons.mail_outline,
                      keyboardType: TextInputType.emailAddress,
                      onChanged: controller.updateEmail,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    AppTextField(
                      label: 'Senha',
                      icon: Icons.lock_outline,
                      obscureText: !state.isPasswordVisible,
                      onChanged: controller.updatePassword,
                      suffix: IconButton(
                        onPressed: controller.togglePasswordVisibility,
                        icon: Icon(
                          state.isPasswordVisible
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () async {
                          if (state.email.trim().isEmpty) {
                            context.go('/forgot-password');
                            return;
                          }
                          await controller.forgotPassword();
                        },
                        child: Text(
                          'Esqueci minha senha',
                          style: AppTypography.titleMedium.copyWith(
                            color: AppColors.primaryNeon,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                    if (state.errorMessage != null) ...[
                      const SizedBox(height: AppSpacing.sm),
                      _InlineError(message: state.errorMessage!),
                    ],
                    const SizedBox(height: AppSpacing.lg),
                    AppButton(
                      label: 'ENTRAR',
                      isLoading: state.isLoading,
                      height: 64,
                      onPressed: () async {
                        final ok = await controller.login();
                        if (ok && context.mounted) {
                          await ref
                              .read(firstAccessControllerProvider.notifier)
                              .loadProgress();
                          if (context.mounted) context.go('/splash');
                        }
                      },
                    ),
                    const SizedBox(height: 34),
                    const AuthDivider(),
                    const SizedBox(height: 34),
                    AppSocialButton(
                      type: AppSocialButtonType.google,
                      isLoading: state.isLoading,
                      onPressed: () async {
                        final ok = await controller.loginWithGoogle();
                        if (ok && context.mounted) {
                          await ref
                              .read(firstAccessControllerProvider.notifier)
                              .loadProgress();
                          if (context.mounted) context.go('/splash');
                        }
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppSocialButton(
                      type: AppSocialButtonType.apple,
                      isLoading: state.isLoading,
                      onPressed: () async {
                        final ok = await controller.loginWithApple();
                        if (ok && context.mounted) context.go('/splash');
                      },
                    ),
                    const SizedBox(height: 42),
                    AuthFooterLink(
                      text: 'Não tem uma conta?',
                      linkText: 'Criar conta',
                      onTap: () {
                        controller.goToRegister();
                        context.go('/register');
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AuthGradientBackground extends StatelessWidget {
  const _AuthGradientBackground({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0D1A1B),
            AppColors.backgroundDark,
            AppColors.purpleDark,
          ],
          stops: [0, .58, 1],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 120,
            right: -100,
            child: _Glow(
              color: AppColors.primaryNeon.withValues(alpha: .12),
              size: 260,
            ),
          ),
          Positioned(
            bottom: -80,
            left: -120,
            child: _Glow(
              color: AppColors.purple.withValues(alpha: .22),
              size: 320,
            ),
          ),
          Positioned.fill(child: child),
        ],
      ),
    );
  }
}

class _Glow extends StatelessWidget {
  const _Glow({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: color, blurRadius: 120, spreadRadius: 40)],
      ),
    );
  }
}

class _InlineError extends StatelessWidget {
  const _InlineError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        message,
        style: AppTypography.caption.copyWith(color: AppColors.danger),
      ),
    );
  }
}
