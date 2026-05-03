import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_scaffold.dart';
import '../../../../core/widgets/app_text_field.dart';

class VerificationCodePage extends StatelessWidget {
  const VerificationCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Verificar código',
      showBack: true,
      child: ListView(
        children: [
          const AppCard(
            gradient: LinearGradient(
              colors: [AppColors.surfaceDark, Color(0x332A4A18)],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.mark_email_unread_outlined,
                  color: AppColors.primaryGreen,
                  size: 44,
                ),
                SizedBox(height: 16),
                Text('Enviamos um código para seu e-mail.'),
                SizedBox(height: 8),
                Text('Digite o código para continuar com segurança.'),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const AppTextField(
            label: 'Código de 6 dígitos',
            icon: Icons.pin_outlined,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 24),
          AppButton(
            label: 'Verificar código',
            onPressed: () => context.go('/complete-profile'),
          ),
          const SizedBox(height: 8),
          AppButton(
            label: 'Reenviar código',
            isSecondary: true,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
