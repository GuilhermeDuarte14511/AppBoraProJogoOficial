import 'package:flutter/material.dart';

import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_scaffold.dart';

class AuthFormPage extends StatelessWidget {
  const AuthFormPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.button,
    required this.fields,
    required this.onSubmit,
  });

  final String title;
  final String subtitle;
  final String button;
  final List<Widget> fields;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: title,
      showBack: true,
      child: ListView(
        children: [
          const SizedBox(height: 40),
          Text(title, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text(subtitle),
          const SizedBox(height: 28),
          for (final field in fields) ...[field, const SizedBox(height: 16)],
          const SizedBox(height: 16),
          AppButton(label: button, onPressed: onSubmit),
        ],
      ),
    );
  }
}
