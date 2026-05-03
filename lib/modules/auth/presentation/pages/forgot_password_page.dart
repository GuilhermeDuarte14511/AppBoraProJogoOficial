import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/app_text_field.dart';
import '../widgets/auth_form_page.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthFormPage(
      title: 'Recuperar senha',
      subtitle: 'Informe seu e-mail para receber o link.',
      button: 'ENVIAR',
      onSubmit: () => context.go('/login'),
      fields: const [AppTextField(label: 'E-mail', icon: Icons.mail_outline)],
    );
  }
}
