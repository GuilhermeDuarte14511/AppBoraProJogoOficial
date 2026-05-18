import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('camada domain nao depende de Flutter, Firebase, Riverpod ou rotas', () {
    final forbiddenImports = [
      'package:flutter/',
      'package:firebase',
      'package:flutter_riverpod/',
      'package:go_router/',
      '/presentation/',
      '/infrastructure/',
    ];

    final violations = Directory('lib/modules')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) {
          final path = file.path.replaceAll('\\', '/');
          return path.contains('/domain/') && path.endsWith('.dart');
        })
        .expand((file) {
          final lines = file.readAsLinesSync();
          return [
            for (var i = 0; i < lines.length; i++)
              if (forbiddenImports.any(lines[i].contains))
                '${file.path}:${i + 1}: ${lines[i].trim()}',
          ];
        })
        .toList();

    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  test('camada presentation nao instancia infraestrutura concreta', () {
    final forbiddenImports = [
      '/infrastructure/',
      'DataConnectConfig',
      'FirebaseDataConnect',
      'FirebaseAuth',
      'FirebaseStorage',
      'FirebaseMessaging',
      'RepositoryProvider',
    ];

    final violations = Directory('lib/modules')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) {
          final path = file.path.replaceAll('\\', '/');
          return path.contains('/presentation/') && path.endsWith('.dart');
        })
        .expand((file) {
          if (file.path.endsWith('_providers.dart') || file.path.endsWith('_di.dart') || file.path.contains('.g.dart')) {
             return const <String>[];
          }
          final lines = file.readAsLinesSync();
          return [
            for (var i = 0; i < lines.length; i++)
              if (forbiddenImports.any(lines[i].contains))
                '${file.path}:${i + 1}: ${lines[i].trim()}',
          ];
        })
        .toList();

    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  test('arquivos de producao permanecem focados', () {
    const maxLines = 360;

    final violations = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) {
          final path = file.path.replaceAll('\\', '/');
          return path.endsWith('.dart') &&
              !path.contains('/generated/') &&
              !path.endsWith('.g.dart') &&
              !path.endsWith('firebase_options.dart') &&
              file.readAsLinesSync().length > maxLines;
        })
        .map((file) {
          final lines = file.readAsLinesSync().length;
          return '${file.path}: $lines linhas';
        })
        .toList();

    expect(violations, isEmpty, reason: violations.join('\n'));
  });

  test('core nao depende de detalhes dos modulos', () {
    final violations = Directory('lib/core')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) {
          final path = file.path.replaceAll('\\', '/');
          return path.endsWith('.dart') &&
              !path.contains('/router/') &&
              !path.contains('/data_connect/generated/');
        })
        .expand((file) {
          final lines = file.readAsLinesSync();
          return [
            for (var i = 0; i < lines.length; i++)
              if (lines[i].contains('/modules/') ||
                  lines[i].contains('../../modules/'))
                '${file.path}:${i + 1}: ${lines[i].trim()}',
          ];
        })
        .toList();

    expect(violations, isEmpty, reason: violations.join('\n'));
  });
}
