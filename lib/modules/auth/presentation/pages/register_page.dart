import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../providers/register_controller.dart';
import '../widgets/auth_footer_link.dart';
import '../widgets/auth_form_card.dart';
import '../widgets/auth_header.dart';

class RegisterPage extends ConsumerWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(registerControllerProvider);
    final controller = ref.read(registerControllerProvider.notifier);

    return Scaffold(
      body: _RegisterBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(28, 56, 28, 28),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 430),
                child: Column(
                  children: [
                    const AuthHeader(
                      subtitle: 'Onde a várzea vira Champions.',
                      showLogoIcon: false,
                    ),
                    const SizedBox(height: 44),
                    AuthFormCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Criar conta',
                            style: AppTypography.titleLarge.copyWith(
                              color: AppColors.textPrimary,
                              fontSize: 30,
                            ),
                          ),
                          const SizedBox(height: 34),
                          AppTextField(
                            label: 'Nome Completo',
                            placeholder: 'Ex: Neymar Júnior',
                            icon: Icons.person_outline,
                            showLabel: true,
                            onChanged: controller.updateNomeCompleto,
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          AppTextField(
                            label: 'E-mail',
                            placeholder: 'seu@email.com',
                            icon: Icons.mail_outline,
                            keyboardType: TextInputType.emailAddress,
                            showLabel: true,
                            onChanged: controller.updateEmail,
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          AppTextField(
                            label: 'WhatsApp / Celular',
                            placeholder: '(00) 00000-0000',
                            icon: Icons.call_outlined,
                            keyboardType: TextInputType.phone,
                            showLabel: true,
                            onChanged: controller.updateWhatsapp,
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          AppTextField(
                            label: 'Senha',
                            placeholder: '••••••••',
                            icon: Icons.lock_outline,
                            obscureText: !state.isPasswordVisible,
                            showLabel: true,
                            onChanged: controller.updateSenha,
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
                          const SizedBox(height: AppSpacing.lg),
                          AppTextField(
                            label: 'Confirmar Senha',
                            placeholder: '••••••••',
                            icon: Icons.lock_reset_outlined,
                            obscureText: !state.isConfirmPasswordVisible,
                            showLabel: true,
                            onChanged: controller.updateConfirmarSenha,
                            suffix: IconButton(
                              onPressed:
                                  controller.toggleConfirmPasswordVisibility,
                              icon: Icon(
                                state.isConfirmPasswordVisible
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                          const SizedBox(height: 26),
                          _TermsRow(
                            accepted: state.aceitarTermos,
                            onTap: controller.toggleAceitarTermos,
                          ),
                          if (state.errorMessage != null) ...[
                            const SizedBox(height: AppSpacing.md),
                            Text(
                              state.errorMessage!,
                              style: AppTypography.caption.copyWith(
                                color: AppColors.danger,
                              ),
                            ),
                          ],
                          const SizedBox(height: 34),
                          AppButton(
                            label: 'CRIAR CONTA →',
                            height: 64,
                            isLoading: state.isLoading,
                            onPressed: () async {
                              final ok = await controller.register();
                              if (ok && context.mounted) {
                                context.go('/first-access/welcome');
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    AuthFooterLink(
                      text: 'Já tenho conta.',
                      linkText: 'Entrar',
                      onTap: () {
                        controller.goToLogin();
                        context.go('/login');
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

class _TermsRow extends StatelessWidget {
  const _TermsRow({required this.accepted, required this.onTap});

  final bool accepted;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            width: 24,
            height: 24,
            margin: const EdgeInsets.only(top: 2),
            decoration: BoxDecoration(
              color: accepted ? AppColors.primaryNeon : Colors.transparent,
              borderRadius: BorderRadius.circular(7),
              border: Border.all(
                color: accepted
                    ? AppColors.primaryNeon
                    : AppColors.borderNeonSubtle,
                width: 1.5,
              ),
            ),
            child: accepted
                ? const Icon(
                    Icons.check,
                    color: AppColors.primaryNeonDarkText,
                    size: 18,
                  )
                : null,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: AppTypography.body.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: 16,
                  height: 1.35,
                ),
                children: [
                  const TextSpan(text: 'Li e concordo com os '),
                  TextSpan(
                    text: 'Termos de Serviço',
                    style: const TextStyle(color: AppColors.primaryNeon),
                    recognizer: TapGestureRecognizer()..onTap = () {},
                  ),
                  const TextSpan(text: ' e '),
                  TextSpan(
                    text: 'Política de Privacidade.',
                    style: const TextStyle(color: AppColors.primaryNeon),
                    recognizer: TapGestureRecognizer()..onTap = () {},
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RegisterBackground extends StatelessWidget {
  const _RegisterBackground({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF081222),
            AppColors.backgroundDark,
            Color(0xFF071A25),
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: .11,
              child: CustomPaint(painter: _PitchPainter()),
            ),
          ),
          Positioned.fill(child: child),
        ],
      ),
    );
  }
}

class _PitchPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.textSecondary.withValues(alpha: .3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final y = size.height * .66;
    canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    canvas.drawCircle(Offset(size.width / 2, y), 56, paint);
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height * .86),
        width: 180,
        height: 120,
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
