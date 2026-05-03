import 'package:equatable/equatable.dart';

import '../../../../core/enums/tipo_notificacao_enum.dart';

class Notificacao extends Equatable {
  Notificacao({
    required this.id,
    required this.usuarioId,
    required this.titulo,
    required this.mensagem,
    required this.tipo,
    required this.lida,
    required this.createdAt,
  }) {
    if (titulo.trim().isEmpty) {
      throw ArgumentError.value(titulo, 'titulo', 'titulo cannot be empty.');
    }
    if (mensagem.trim().isEmpty) {
      throw ArgumentError.value(mensagem, 'mensagem', 'mensagem cannot be empty.');
    }
  }

  final String id;
  final String usuarioId;
  final String titulo;
  final String mensagem;
  final TipoNotificacaoEnum tipo;
  final bool lida;
  final DateTime createdAt;

  Notificacao marcarComoLida() => copyWith(lida: true);

  Notificacao copyWith({
    String? id,
    String? usuarioId,
    String? titulo,
    String? mensagem,
    TipoNotificacaoEnum? tipo,
    bool? lida,
    DateTime? createdAt,
  }) {
    return Notificacao(
      id: id ?? this.id,
      usuarioId: usuarioId ?? this.usuarioId,
      titulo: titulo ?? this.titulo,
      mensagem: mensagem ?? this.mensagem,
      tipo: tipo ?? this.tipo,
      lida: lida ?? this.lida,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [id, usuarioId, titulo, mensagem, tipo, lida, createdAt];
}
