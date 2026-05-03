import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_badge.dart';

class PresenceStatusBadge extends StatelessWidget {
  const PresenceStatusBadge({required this.status, super.key});

  final String status;

  @override
  Widget build(BuildContext context) => AppBadge(label: status, color: AppColors.primaryGreen);
}
