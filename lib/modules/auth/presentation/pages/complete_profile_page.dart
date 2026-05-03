import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/app_text_field.dart';
import '../widgets/auth_form_page.dart';

class CompleteProfilePage extends StatelessWidget {
  const CompleteProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthFormPage(
      title: 'Perfil esportivo',
      subtitle: 'Complete seus dados para entrar em campo.',
      button: 'CONTINUAR',
      onSubmit: () => context.go('/setup-skills'),
      fields: const [
        AppTextField(label: 'Apelido', icon: Icons.badge_outlined),
        AppTextField(label: 'Cidade', icon: Icons.location_city_outlined),
        AppTextField(label: 'Número da camisa', icon: Icons.numbers),
      ],
    );
  }
}
