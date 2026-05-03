import 'package:flutter/material.dart';

class AppErrorView extends StatelessWidget {
  const AppErrorView({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SelectableText.rich(
        TextSpan(
          text: 'Não foi possível carregar.\n',
          style: Theme.of(context).textTheme.titleMedium,
          children: [
            TextSpan(text: message, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
