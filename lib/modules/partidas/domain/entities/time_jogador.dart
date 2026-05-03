import 'package:equatable/equatable.dart';

class TimeJogador extends Equatable {
  const TimeJogador({
    required this.id,
    required this.timePartidaId,
    required this.usuarioId,
    required this.createdAt,
  });

  final String id;
  final String timePartidaId;
  final String usuarioId;
  final DateTime createdAt;

  TimeJogador copyWith({
    String? id,
    String? timePartidaId,
    String? usuarioId,
    DateTime? createdAt,
  }) {
    return TimeJogador(
      id: id ?? this.id,
      timePartidaId: timePartidaId ?? this.timePartidaId,
      usuarioId: usuarioId ?? this.usuarioId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [id, timePartidaId, usuarioId, createdAt];
}
