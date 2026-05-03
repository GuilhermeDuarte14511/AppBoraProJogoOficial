import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class StatCounter extends StatelessWidget {
  const StatCounter({required this.label, required this.value, this.onMinus, this.onPlus, super.key});

  final String label;
  final int value;
  final VoidCallback? onMinus;
  final VoidCallback? onPlus;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x33334155)),
      ),
      child: Column(
        children: [
          Text(label, style: Theme.of(context).textTheme.labelLarge),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(onPressed: onMinus, icon: const Icon(Icons.remove_circle_outline)),
              Text('$value', style: Theme.of(context).textTheme.headlineMedium),
              IconButton(onPressed: onPlus, icon: const Icon(Icons.add_circle, color: AppColors.primaryGreen)),
            ],
          ),
        ],
      ),
    );
  }
}
