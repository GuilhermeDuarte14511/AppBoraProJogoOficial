import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/app_avatar.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    required this.nomeUsuario,
    required this.hasNotification,
    required this.onNotificationsTap,
    this.fotoUrl,
    super.key,
  });

  final String nomeUsuario;
  final String? fotoUrl;
  final bool hasNotification;
  final VoidCallback onNotificationsTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 66,
      padding: const EdgeInsets.symmetric(horizontal: 22),
      decoration: const BoxDecoration(
        color: Color(0xFF050A18),
        border: Border(
          bottom: BorderSide(color: AppColors.borderSubtle, width: .8),
        ),
      ),
      child: Row(
        children: [
          AppAvatar(
            label: nomeUsuario,
            imageUrl: fotoUrl,
            size: 46,
            highlight: true,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              'BORA JOGO',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTypography.brand.copyWith(
                color: AppColors.primaryNeon,
                fontSize: 22,
                letterSpacing: 3.4,
              ),
            ),
          ),
          IconButton(
            onPressed: onNotificationsTap,
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(
                  Icons.notifications_none,
                  color: AppColors.textMuted,
                  size: 31,
                ),
                if (hasNotification)
                  Positioned(
                    right: 1,
                    top: 2,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFA6A6),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
