import 'package:equatable/equatable.dart';

import '../../../../core/enums/status_partida_enum.dart';
import '../../../../core/enums/tipo_partida_enum.dart';
import '../../../../core/value_objects/money.dart';

class Partida extends Equatable {
  Partida({
    required this.id,
    required this.grupoId,
    required this.titulo,
    this.descricao,
    required this.dataHoraInicio,
    this.dataHoraFim,
    this.local,
    required this.tipo,
    required this.status,
    required this.limiteJogadores,
    Object? valorAvulso,
    required this.permiteConvidados,
    required this.exigeAprovacaoExternos,
    required this.contabilizaRanking,
    required this.permiteEvolucaoOverall,
    required this.criadaPor,
    required this.createdAt,
    this.updatedAt,
  }) : valorAvulso = _moneyOrZero(valorAvulso) {
    if (titulo.trim().isEmpty) {
      throw ArgumentError.value(titulo, 'titulo', 'titulo cannot be empty.');
    }
    if (limiteJogadores <= 0) {
      throw ArgumentError.value(limiteJogadores, 'limiteJogadores', 'limiteJogadores must be greater than zero.');
    }
  }

  factory Partida.fake({int limiteJogadores = 14}) {
    final now = DateTime(2026, 4, 30, 21);
    return Partida(
      id: 'p1',
      grupoId: 'g1',
      titulo: 'Pelada Quarta 21h',
      descricao: 'Jogo semanal na Arena Soccer Club',
      dataHoraInicio: now,
      dataHoraFim: now.add(const Duration(minutes: 90)),
      local: 'Arena Soccer Club',
      tipo: TipoPartidaEnum.recorrente,
      status: StatusPartidaEnum.aberta,
      limiteJogadores: limiteJogadores,
      valorAvulso: 30,
      permiteConvidados: true,
      exigeAprovacaoExternos: true,
      contabilizaRanking: true,
      permiteEvolucaoOverall: true,
      criadaPor: 'admin',
      createdAt: now,
      updatedAt: now,
    );
  }

  final String id;
  final String grupoId;
  final String titulo;
  final String? descricao;
  final DateTime dataHoraInicio;
  final DateTime? dataHoraFim;
  final String? local;
  final TipoPartidaEnum tipo;
  final StatusPartidaEnum status;
  final int limiteJogadores;
  final Money valorAvulso;
  final bool permiteConvidados;
  final bool exigeAprovacaoExternos;
  final bool contabilizaRanking;
  final bool permiteEvolucaoOverall;
  final String criadaPor;
  final DateTime createdAt;
  final DateTime? updatedAt;

  bool get estaAberta => status == StatusPartidaEnum.aberta;
  bool get estaFinalizada => status == StatusPartidaEnum.finalizada;
  bool get aguardandoFechamento => status == StatusPartidaEnum.aguardandoFechamento;
  bool get permiteConfirmacao => status == StatusPartidaEnum.aberta || status == StatusPartidaEnum.confirmada;

  Partida confirmar() => copyWith(status: StatusPartidaEnum.confirmada, updatedAt: DateTime.now());

  Partida iniciar() => copyWith(status: StatusPartidaEnum.emAndamento, updatedAt: DateTime.now());

  Partida marcarAguardandoFechamento() => copyWith(status: StatusPartidaEnum.aguardandoFechamento, updatedAt: DateTime.now());

  Partida finalizar() => copyWith(status: StatusPartidaEnum.finalizada, updatedAt: DateTime.now());

  Partida cancelar() => copyWith(status: StatusPartidaEnum.cancelada, updatedAt: DateTime.now());

  Partida copyWith({
    String? id,
    String? grupoId,
    String? titulo,
    String? descricao,
    DateTime? dataHoraInicio,
    DateTime? dataHoraFim,
    String? local,
    TipoPartidaEnum? tipo,
    StatusPartidaEnum? status,
    int? limiteJogadores,
    Object? valorAvulso,
    bool? permiteConvidados,
    bool? exigeAprovacaoExternos,
    bool? contabilizaRanking,
    bool? permiteEvolucaoOverall,
    String? criadaPor,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Partida(
      id: id ?? this.id,
      grupoId: grupoId ?? this.grupoId,
      titulo: titulo ?? this.titulo,
      descricao: descricao ?? this.descricao,
      dataHoraInicio: dataHoraInicio ?? this.dataHoraInicio,
      dataHoraFim: dataHoraFim ?? this.dataHoraFim,
      local: local ?? this.local,
      tipo: tipo ?? this.tipo,
      status: status ?? this.status,
      limiteJogadores: limiteJogadores ?? this.limiteJogadores,
      valorAvulso: valorAvulso ?? this.valorAvulso,
      permiteConvidados: permiteConvidados ?? this.permiteConvidados,
      exigeAprovacaoExternos: exigeAprovacaoExternos ?? this.exigeAprovacaoExternos,
      contabilizaRanking: contabilizaRanking ?? this.contabilizaRanking,
      permiteEvolucaoOverall: permiteEvolucaoOverall ?? this.permiteEvolucaoOverall,
      criadaPor: criadaPor ?? this.criadaPor,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  static Money _moneyOrZero(Object? value) {
    if (value == null) return Money.zero();
    if (value is Money) return value;
    if (value is num) return Money(value.toDouble());
    throw ArgumentError.value(value, 'valorAvulso', 'valorAvulso must be Money or num.');
  }

  @override
  List<Object?> get props => [
        id,
        grupoId,
        titulo,
        descricao,
        dataHoraInicio,
        dataHoraFim,
        local,
        tipo,
        status,
        limiteJogadores,
        valorAvulso,
        permiteConvidados,
        exigeAprovacaoExternos,
        contabilizaRanking,
        permiteEvolucaoOverall,
        criadaPor,
        createdAt,
        updatedAt,
      ];
}
