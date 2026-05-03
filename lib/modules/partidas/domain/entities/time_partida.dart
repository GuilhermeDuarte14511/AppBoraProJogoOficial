import 'package:equatable/equatable.dart';

import '../../../../core/value_objects/overall.dart';
import '../../../usuarios/domain/entities/usuario.dart';

class TimePartida extends Equatable {
  TimePartida({
    required this.id,
    required this.partidaId,
    required this.nome,
    this.cor,
    Object? mediaOverall,
    required this.createdAt,
    this.jogadores = const [],
  }) : mediaOverall = _overallOrNull(mediaOverall);

  final String id;
  final String partidaId;
  final String nome;
  final String? cor;
  final Overall? mediaOverall;
  final DateTime createdAt;
  final List<Usuario> jogadores;

  TimePartida copyWith({
    String? id,
    String? partidaId,
    String? nome,
    String? cor,
    Object? mediaOverall,
    DateTime? createdAt,
    List<Usuario>? jogadores,
  }) {
    return TimePartida(
      id: id ?? this.id,
      partidaId: partidaId ?? this.partidaId,
      nome: nome ?? this.nome,
      cor: cor ?? this.cor,
      mediaOverall: mediaOverall ?? this.mediaOverall,
      createdAt: createdAt ?? this.createdAt,
      jogadores: jogadores ?? this.jogadores,
    );
  }

  static Overall? _overallOrNull(Object? value) {
    if (value == null) return null;
    if (value is Overall) return value;
    if (value is int) return Overall(value);
    if (value is double) return Overall(value.round().clamp(0, 99));
    throw ArgumentError.value(value, 'mediaOverall', 'mediaOverall must be Overall or num.');
  }

  @override
  List<Object?> get props => [id, partidaId, nome, cor, mediaOverall, createdAt, jogadores];
}
