import 'package:equatable/equatable.dart';

import '../../../../core/value_objects/money.dart';

class Grupo extends Equatable {
  Grupo({
    required this.id,
    required this.nome,
    required this.descricao,
    required this.fotoUrl,
    required this.cidade,
    required this.localPadrao,
    required Object? diaSemana,
    required this.horarioPadrao,
    required this.duracaoMinutos,
    Object? valorMensal,
    Object? valorAvulso,
    required this.limiteJogadores,
    required this.criadoPor,
    required this.permiteConvidados,
    required this.exigeAprovacaoExternos,
    required this.permiteRanking,
    required this.permiteEvolucaoCartinha,
    required this.ativo,
    required this.createdAt,
    required this.updatedAt,
  })  : diaSemana = _diaSemana(diaSemana),
        valorMensal = _moneyOrZero(valorMensal),
        valorAvulso = _moneyOrZero(valorAvulso) {
    if (nome.trim().isEmpty) {
      throw ArgumentError.value(nome, 'nome', 'nome cannot be empty.');
    }
    if (limiteJogadores <= 0) {
      throw ArgumentError.value(limiteJogadores, 'limiteJogadores', 'limiteJogadores must be greater than zero.');
    }
    if (duracaoMinutos <= 0) {
      throw ArgumentError.value(duracaoMinutos, 'duracaoMinutos', 'duracaoMinutos must be greater than zero.');
    }
  }

  final String id;
  final String nome;
  final String? descricao;
  final String? fotoUrl;
  final String? cidade;
  final String? localPadrao;
  final int? diaSemana;
  final String? horarioPadrao;
  final int duracaoMinutos;
  final Money valorMensal;
  final Money valorAvulso;
  final int limiteJogadores;
  final String criadoPor;
  final bool permiteConvidados;
  final bool exigeAprovacaoExternos;
  final bool permiteRanking;
  final bool permiteEvolucaoCartinha;
  final bool ativo;
  final DateTime createdAt;
  final DateTime? updatedAt;

  bool get possuiMensalidade => valorMensal.isPositive;
  bool get possuiValorAvulso => valorAvulso.isPositive;

  Grupo ativar() => copyWith(ativo: true, updatedAt: DateTime.now());

  Grupo desativar() => copyWith(ativo: false, updatedAt: DateTime.now());

  Grupo copyWith({
    String? id,
    String? nome,
    String? descricao,
    String? fotoUrl,
    String? cidade,
    String? localPadrao,
    Object? diaSemana,
    String? horarioPadrao,
    int? duracaoMinutos,
    Object? valorMensal,
    Object? valorAvulso,
    int? limiteJogadores,
    String? criadoPor,
    bool? permiteConvidados,
    bool? exigeAprovacaoExternos,
    bool? permiteRanking,
    bool? permiteEvolucaoCartinha,
    bool? ativo,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Grupo(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      descricao: descricao ?? this.descricao,
      fotoUrl: fotoUrl ?? this.fotoUrl,
      cidade: cidade ?? this.cidade,
      localPadrao: localPadrao ?? this.localPadrao,
      diaSemana: diaSemana ?? this.diaSemana,
      horarioPadrao: horarioPadrao ?? this.horarioPadrao,
      duracaoMinutos: duracaoMinutos ?? this.duracaoMinutos,
      valorMensal: valorMensal ?? this.valorMensal,
      valorAvulso: valorAvulso ?? this.valorAvulso,
      limiteJogadores: limiteJogadores ?? this.limiteJogadores,
      criadoPor: criadoPor ?? this.criadoPor,
      permiteConvidados: permiteConvidados ?? this.permiteConvidados,
      exigeAprovacaoExternos: exigeAprovacaoExternos ?? this.exigeAprovacaoExternos,
      permiteRanking: permiteRanking ?? this.permiteRanking,
      permiteEvolucaoCartinha: permiteEvolucaoCartinha ?? this.permiteEvolucaoCartinha,
      ativo: ativo ?? this.ativo,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  static int? _diaSemana(Object? value) {
    if (value == null || value is int) return value as int?;
    return null;
  }

  static Money _moneyOrZero(Object? value) {
    if (value == null) return Money.zero();
    if (value is Money) return value;
    if (value is num) return Money(value.toDouble());
    throw ArgumentError.value(value, 'money', 'Money must be Money or num.');
  }

  @override
  List<Object?> get props => [
        id,
        nome,
        descricao,
        fotoUrl,
        cidade,
        localPadrao,
        diaSemana,
        horarioPadrao,
        duracaoMinutos,
        valorMensal,
        valorAvulso,
        limiteJogadores,
        criadoPor,
        permiteConvidados,
        exigeAprovacaoExternos,
        permiteRanking,
        permiteEvolucaoCartinha,
        ativo,
        createdAt,
        updatedAt,
      ];
}
