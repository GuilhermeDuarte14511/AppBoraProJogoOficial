import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/entities/onboarding_step.dart';

class OnboardingSlide extends StatelessWidget {
  const OnboardingSlide({required this.step, required this.index, super.key});

  final OnboardingStep step;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 104, 28, 190),
      child: Column(
        children: [
          Flexible(
            flex: 6,
            child: _HeroPanel(step: step, index: index),
          ),
          const SizedBox(height: 34),
          Text(
            step.title,
            textAlign: TextAlign.center,
            style: AppTypography.titleLarge.copyWith(
              color: AppColors.textPrimary,
              fontSize: 30,
              height: 1.12,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            step.description,
            textAlign: TextAlign.center,
            style: AppTypography.body.copyWith(
              color: AppColors.textSecondary,
              fontSize: 17,
              height: 1.45,
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}

class _HeroPanel extends StatelessWidget {
  const _HeroPanel({required this.step, required this.index});

  final OnboardingStep step;
  final int index;

  @override
  Widget build(BuildContext context) {
    final visual = _visualFor(step.visual);

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxHeight: 420),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: visual.colors,
        ),
        borderRadius: BorderRadius.circular(34),
        border: Border.all(color: AppColors.borderSubtle),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryNeon.withValues(alpha: .10),
            blurRadius: 46,
            offset: const Offset(0, 22),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Positioned.fill(child: _PitchLines()),
          Icon(
            visual.icon,
            size: 112,
            color: AppColors.primaryNeon.withValues(alpha: .95),
          ),
          Positioned(bottom: 36, child: _MiniCards(index: index)),
        ],
      ),
    );
  }

  _OnboardingVisual _visualFor(OnboardingStepVisual visual) => switch (visual) {
    OnboardingStepVisual.organization => const _OnboardingVisual(
      icon: Icons.stadium_outlined,
      colors: [Color(0xFF0B2F2A), Color(0xFF213B08)],
    ),
    OnboardingStepVisual.teams => const _OnboardingVisual(
      icon: Icons.groups_2_outlined,
      colors: [Color(0xFF0D2238), Color(0xFF243B11)],
    ),
    OnboardingStepVisual.payments => const _OnboardingVisual(
      icon: Icons.payments_outlined,
      colors: [Color(0xFF201B34), Color(0xFF2D310B)],
    ),
    OnboardingStepVisual.cardEvolution => const _OnboardingVisual(
      icon: Icons.workspace_premium_outlined,
      colors: [Color(0xFF14123A), AppColors.backgroundDark],
    ),
  };
}

class _OnboardingVisual {
  const _OnboardingVisual({required this.icon, required this.colors});

  final IconData icon;
  final List<Color> colors;
}

class _MiniCards extends StatelessWidget {
  const _MiniCards({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final labels = switch (index) {
      0 => ['GRUPO', 'JOGO', 'CONVITE'],
      1 => ['12/14', 'TIME A', 'TIME B'],
      2 => ['PAGO', 'PENDENTE', 'CAIXA'],
      _ => ['85 OVR', 'ATA', 'RIT 88'],
    };

    return Row(
      children: labels
          .map(
            (label) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 5),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.surfaceDark.withValues(alpha: .78),
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(
                  color: AppColors.primaryNeon.withValues(alpha: .28),
                ),
              ),
              child: Text(
                label,
                style: AppTypography.badge.copyWith(
                  color: AppColors.textPrimary,
                  fontSize: 11,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _PitchLines extends StatelessWidget {
  const _PitchLines();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _PitchLinesPainter());
  }
}

class _PitchLinesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: .12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3;
    final rect = Rect.fromLTWH(42, 50, size.width - 84, size.height - 100);
    canvas.drawRect(rect, paint);
    canvas.drawLine(
      Offset(size.width / 2, rect.top),
      Offset(size.width / 2, rect.bottom),
      paint,
    );
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), 42, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
