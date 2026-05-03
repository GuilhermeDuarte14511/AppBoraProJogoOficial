import 'package:equatable/equatable.dart';

import '../../../../core/enums/papel_membro_enum.dart';
import '../../../../core/enums/status_membro_enum.dart';

class GrupoMembro extends Equatable {
  const GrupoMembro({
    required this.id,
    required this.grupoId,
    required this.usuarioId,
    required this.papel,
    required this.status,
    required this.mensalista,
    required this.dataEntrada,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String grupoId;
  final String usuarioId;
  final PapelMembroEnum papel;
  final StatusMembroEnum status;
  final bool mensalista;
  final DateTime dataEntrada;
  final DateTime createdAt;
  final DateTime? updatedAt;

  bool get isAdmin => papel == PapelMembroEnum.administrador;
  bool get isDono => papel == PapelMembroEnum.dono;
  bool get podeGerenciarGrupo => isDono || isAdmin;
  bool get estaAtivo => status == StatusMembroEnum.ativo;

  GrupoMembro ativar() => copyWith(status: StatusMembroEnum.ativo, updatedAt: DateTime.now());

  GrupoMembro bloquear() => copyWith(status: StatusMembroEnum.bloqueado, updatedAt: DateTime.now());

  GrupoMembro remover() => copyWith(status: StatusMembroEnum.removido, updatedAt: DateTime.now());

  GrupoMembro tornarAdministrador() => copyWith(papel: PapelMembroEnum.administrador, updatedAt: DateTime.now());

  GrupoMembro copyWith({
    String? id,
    String? grupoId,
    String? usuarioId,
    PapelMembroEnum? papel,
    StatusMembroEnum? status,
    bool? mensalista,
    DateTime? dataEntrada,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return GrupoMembro(
      id: id ?? this.id,
      grupoId: grupoId ?? this.grupoId,
      usuarioId: usuarioId ?? this.usuarioId,
      papel: papel ?? this.papel,
      status: status ?? this.status,
      mensalista: mensalista ?? this.mensalista,
      dataEntrada: dataEntrada ?? this.dataEntrada,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        grupoId,
        usuarioId,
        papel,
        status,
        mensalista,
        dataEntrada,
        createdAt,
        updatedAt,
      ];
}
