import 'package:equatable/equatable.dart';

import '../../../../core/enums/status_solicitacao_entrada_enum.dart';

class SolicitacaoEntrada extends Equatable {
  SolicitacaoEntrada({
    required this.id,
    this.grupoId,
    this.partidaId,
    required this.usuarioId,
    this.mensagem,
    required this.status,
    this.avaliadoPor,
    this.avaliadoEm,
    required this.createdAt,
  }) {
    if ((grupoId == null || grupoId!.trim().isEmpty) && (partidaId == null || partidaId!.trim().isEmpty)) {
      throw ArgumentError('SolicitacaoEntrada must have grupoId or partidaId.');
    }
    if (usuarioId.trim().isEmpty) {
      throw ArgumentError.value(usuarioId, 'usuarioId', 'usuarioId cannot be empty.');
    }
  }

  final String id;
  final String? grupoId;
  final String? partidaId;
  final String usuarioId;
  final String? mensagem;
  final StatusSolicitacaoEntradaEnum status;
  final String? avaliadoPor;
  final DateTime? avaliadoEm;
  final DateTime createdAt;

  bool get pendente => status == StatusSolicitacaoEntradaEnum.pendente;
  bool get aprovada => status == StatusSolicitacaoEntradaEnum.aprovada;

  SolicitacaoEntrada aprovar(String adminId) => copyWith(
        status: StatusSolicitacaoEntradaEnum.aprovada,
        avaliadoPor: adminId,
        avaliadoEm: DateTime.now(),
      );

  SolicitacaoEntrada recusar(String adminId) => copyWith(
        status: StatusSolicitacaoEntradaEnum.recusada,
        avaliadoPor: adminId,
        avaliadoEm: DateTime.now(),
      );

  SolicitacaoEntrada cancelar() => copyWith(status: StatusSolicitacaoEntradaEnum.cancelada);

  SolicitacaoEntrada expirar() => copyWith(status: StatusSolicitacaoEntradaEnum.expirada);

  SolicitacaoEntrada copyWith({
    String? id,
    String? grupoId,
    String? partidaId,
    String? usuarioId,
    String? mensagem,
    StatusSolicitacaoEntradaEnum? status,
    String? avaliadoPor,
    DateTime? avaliadoEm,
    DateTime? createdAt,
  }) {
    return SolicitacaoEntrada(
      id: id ?? this.id,
      grupoId: grupoId ?? this.grupoId,
      partidaId: partidaId ?? this.partidaId,
      usuarioId: usuarioId ?? this.usuarioId,
      mensagem: mensagem ?? this.mensagem,
      status: status ?? this.status,
      avaliadoPor: avaliadoPor ?? this.avaliadoPor,
      avaliadoEm: avaliadoEm ?? this.avaliadoEm,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [id, grupoId, partidaId, usuarioId, mensagem, status, avaliadoPor, avaliadoEm, createdAt];
}
