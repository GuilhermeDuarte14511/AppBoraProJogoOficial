import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppAvatar extends StatelessWidget {
  const AppAvatar({
    required this.label,
    this.imageUrl,
    this.size = 48,
    this.highlight = false,
    super.key,
  });

  final String label;
  final String? imageUrl;
  final double size;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: highlight ? AppColors.primaryGreen : const Color(0x55334155),
          width: highlight ? 2 : 1,
        ),
      ),
      child: CircleAvatar(
        backgroundColor: AppColors.surfaceDarkHigh,
        backgroundImage: imageUrl == null ? null : NetworkImage(imageUrl!),
        child: imageUrl == null ? Text(label.characters.first.toUpperCase()) : null,
      ),
    );
  }
}
