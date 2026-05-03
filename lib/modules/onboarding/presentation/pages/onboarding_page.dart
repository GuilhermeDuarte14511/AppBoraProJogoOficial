import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/enums/onboarding_status_enum.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../auth/presentation/providers/auth_state_provider.dart';
import '../../../first_access/presentation/providers/first_access_controller.dart';
import '../providers/onboarding_controller.dart';
import '../widgets/onboarding_dots.dart';
import '../widgets/onboarding_slide.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(onboardingControllerProvider);
    final controller = ref.read(onboardingControllerProvider.notifier);
    final steps = controller.steps;

    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Stack(
          children: [
            PageView.builder(
              controller: _pageController,
              itemCount: steps.length,
              onPageChanged: controller.setIndex,
              itemBuilder: (context, index) {
                return OnboardingSlide(step: steps[index], index: index);
              },
            ),
            Positioned(top: 20, right: 28, child: _SkipButton(onTap: _finish)),
            Positioned(
              left: 28,
              right: 28,
              bottom: 28,
              child: Column(
                children: [
                  OnboardingDots(
                    currentIndex: state.currentIndex,
                    total: steps.length,
                  ),
                  const SizedBox(height: 34),
                  AppButton(
                    label: controller.isLast ? 'Começar agora' : 'Próximo',
                    icon: Icons.arrow_forward,
                    uppercase: false,
                    height: 68,
                    onPressed: () {
                      if (controller.isLast) {
                        _finish();
                        return;
                      }
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 260),
                        curve: Curves.easeOutCubic,
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _finish() async {
    await ref.read(firstAccessControllerProvider.notifier).markOnboardingSeen();
    if (!mounted) return;
    final session = ref.read(appSessionProvider);
    if (!session.isAuthenticated) {
      context.go('/login');
      return;
    }
    final firstAccess = ref.read(firstAccessControllerProvider);
    context.go(firstAccess.status.nextRoute);
  }
}

class _SkipButton extends StatelessWidget {
  const _SkipButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.surfaceDark.withValues(alpha: .82),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: AppColors.borderSubtle),
        ),
        child: const Text(
          'PULAR',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
          ),
        ),
      ),
    );
  }
}
