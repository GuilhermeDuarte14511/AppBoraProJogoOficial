import 'package:flutter/material.dart';

import '../../../../core/enums/pe_dominante_enum.dart';
import '../../../../core/theme/app_colors.dart';

class DominantFootSelector extends StatelessWidget {
  const DominantFootSelector({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final PeDominanteEnum selected;
  final ValueChanged<PeDominanteEnum> onSelected;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<PeDominanteEnum>(
      segments: PeDominanteEnum.values
          .map((foot) => ButtonSegment(value: foot, label: Text(foot.label)))
          .toList(),
      selected: {selected},
      onSelectionChanged: (value) => onSelected(value.first),
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.primaryNeon
              : AppColors.surfaceDark,
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.primaryNeonDarkText
              : AppColors.textPrimary,
        ),
        side: WidgetStateProperty.all(
          const BorderSide(color: AppColors.borderSubtle),
        ),
      ),
    );
  }
}
