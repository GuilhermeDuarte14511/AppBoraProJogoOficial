import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../auth/di/auth_providers.dart';
import '../../../auth/presentation/providers/auth_state_provider.dart';
import '../../../first_access/presentation/providers/first_access_controller.dart';
import '../utils/splash_route_resolver.dart';

class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();
    Future<void>.delayed(const Duration(milliseconds: 2400), _goNext);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _goNext() async {
    if (!mounted) return;
    final isAuthenticated = await _waitForAuthRestore();
    if (!mounted) return;

    if (isAuthenticated) {
      await ref.read(firstAccessControllerProvider.notifier).loadProgress();
    }
    if (!mounted) return;

    final firstAccess = ref.read(firstAccessControllerProvider);

    context.go(
      resolveSplashRoute(
        isAuthenticated: isAuthenticated,
        hasSeenOnboarding: firstAccess.hasSeenOnboarding,
        firstAccessStatus: firstAccess.status,
      ),
    );
  }

  Future<bool> _waitForAuthRestore() async {
    if (ref.read(appSessionProvider).isAuthenticated) return true;

    try {
      final restoredUser = await ref
          .read(observeAuthStateUseCaseProvider)
          .call()
          .where((user) => user != null)
          .first
          .timeout(const Duration(seconds: 3));
      return restoredUser != null ||
          ref.read(appSessionProvider).isAuthenticated;
    } on TimeoutException {
      return ref.read(appSessionProvider).isAuthenticated;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final pulse = 0.5 + math.sin(_controller.value * math.pi * 2) * 0.5;
          return Stack(
            children: [
              const Positioned.fill(child: _SplashBackground()),
              Positioned.fill(
                child: CustomPaint(painter: _PitchTexturePainter()),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 28),
                  child: Column(
                    children: [
                      const Spacer(flex: 3),
                      _AnimatedLogo(progress: _controller.value),
                      const SizedBox(height: 28),
                      Text(
                        'Bora Jogo',
                        textAlign: TextAlign.center,
                        style: AppTypography.titleLarge.copyWith(
                          color: AppColors.primaryNeon,
                          fontSize: 44,
                          fontWeight: FontWeight.w900,
                          fontStyle: FontStyle.italic,
                          shadows: [
                            Shadow(
                              color: AppColors.primaryNeon.withValues(
                                alpha: .36,
                              ),
                              blurRadius: 20,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Organize sua pelada sem bagunça',
                        textAlign: TextAlign.center,
                        style: AppTypography.titleMedium.copyWith(
                          color: AppColors.textPrimary,
                          fontSize: 22,
                        ),
                      ),
                      const Spacer(flex: 4),
                      _LoadingDots(progress: _controller.value),
                      const SizedBox(height: 28),
                      Opacity(
                        opacity: .52 + pulse * .24,
                        child: Text(
                          'PREMIUM SPORTS EXPERIENCE',
                          textAlign: TextAlign.center,
                          style: AppTypography.badge.copyWith(
                            color: AppColors.textSecondary,
                            letterSpacing: 5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _AnimatedLogo extends StatelessWidget {
  const _AnimatedLogo({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    final pulse = 0.5 + math.sin(progress * math.pi * 2) * 0.5;
    return SizedBox(
      width: 150,
      height: 150,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Transform.scale(
            scale: .88 + pulse * .18,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.primaryNeon.withValues(alpha: .34),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryNeon.withValues(alpha: .18),
                    blurRadius: 46,
                    spreadRadius: 10,
                  ),
                ],
              ),
            ),
          ),
          Container(
            width: 118,
            height: 118,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surfaceDark.withValues(alpha: .84),
              border: Border.all(color: AppColors.surfaceDarkAlt),
            ),
          ),
          Transform.rotate(
            angle: progress * math.pi * 2,
            child: const Icon(
              Icons.sports_soccer,
              size: 72,
              color: AppColors.primaryNeon,
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingDots extends StatelessWidget {
  const _LoadingDots({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    final activeIndex = (progress * 3).floor() % 3;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        final active = activeIndex == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          margin: const EdgeInsets.symmetric(horizontal: 5),
          width: active ? 11 : 8,
          height: active ? 11 : 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.primaryNeon.withValues(alpha: active ? .95 : .28),
          ),
        );
      }),
    );
  }
}

class _SplashBackground extends StatelessWidget {
  const _SplashBackground();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF0B1326),
            AppColors.backgroundDark,
            Color(0xFF06111A),
          ],
        ),
      ),
    );
  }
}

class _PitchTexturePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryNeon.withValues(alpha: .025)
      ..strokeWidth = 1;
    final baseY = size.height * .64;
    for (var i = 0; i < 20; i++) {
      final y = baseY + i * 18;
      canvas.drawLine(Offset(-30, y), Offset(size.width + 30, y + 42), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
