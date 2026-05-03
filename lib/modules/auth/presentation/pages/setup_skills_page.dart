import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_scaffold.dart';

class SetupSkillsPage extends StatelessWidget {
  const SetupSkillsPage({super.key});

  static const _skills = [
    'Ritmo',
    'Finalização',
    'Passe',
    'Drible',
    'Defesa',
    'Físico',
  ];

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Monte sua cartinha',
      child: Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: _skills.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) =>
                  _SkillRow(name: _skills[index], value: 70 + index),
            ),
          ),
          AppButton(
            label: 'SALVAR CARTINHA',
            onPressed: () => context.go('/home'),
          ),
        ],
      ),
    );
  }
}

class _SkillRow extends StatelessWidget {
  const _SkillRow({required this.name, required this.value});

  final String name;
  final int value;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: AppColors.surfaceDark,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(name),
      subtitle: Slider(
        value: value.toDouble(),
        min: 0,
        max: 99,
        onChanged: (_) {},
      ),
      trailing: Text('$value'),
    );
  }
}
