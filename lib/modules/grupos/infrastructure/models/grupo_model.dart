import '../../domain/entities/grupo.dart';

class GrupoModel {
  const GrupoModel({
    required this.id,
    required this.nome,
    required this.descricao,
    required this.fotoUrl,
    required this.cidade,
    required this.localPadrao,
    required this.diaSemana,
    required this.horarioPadrao,
    required this.duracaoMinutos,
    required this.valorMensal,
    required this.valorAvulso,
    required this.limiteJogadores,
    required this.criadoPor,
    required this.permiteConvidados,
    required this.exigeAprovacaoExternos,
    required this.permiteRanking,
    required this.permiteEvolucaoCartinha,
    required this.ativo,
    required this.createdAt,
    required this.updatedAt,
  });

  factory GrupoModel.fromDataConnect(Map<String, dynamic> data) {
    return GrupoModel(
      id: data['id'] as String,
      nome: data['nome'] as String,
      descricao: data['descricao'] as String? ?? '',
      fotoUrl: data['fotoUrl'] as String?,
      cidade: data['cidade'] as String,
      localPadrao: data['localPadrao'] as String,
      diaSemana: data['diaSemana'] as String,
      horarioPadrao: data['horarioPadrao'] as String,
      duracaoMinutos: data['duracaoMinutos'] as int,
      valorMensal: (data['valorMensal'] as num).toDouble(),
      valorAvulso: (data['valorAvulso'] as num).toDouble(),
      limiteJogadores: data['limiteJogadores'] as int,
      criadoPor: data['criadoPor'] as String,
      permiteConvidados: data['permiteConvidados'] as bool,
      exigeAprovacaoExternos: data['exigeAprovacaoExternos'] as bool,
      permiteRanking: data['permiteRanking'] as bool,
      permiteEvolucaoCartinha: data['permiteEvolucaoCartinha'] as bool,
      ativo: data['ativo'] as bool,
      createdAt: DateTime.parse(data['createdAt'] as String),
      updatedAt: DateTime.parse(data['updatedAt'] as String),
    );
  }

  factory GrupoModel.fromEntity(Grupo entity) {
    return GrupoModel(
      id: entity.id,
      nome: entity.nome,
      descricao: entity.descricao ?? '',
      fotoUrl: entity.fotoUrl,
      cidade: entity.cidade ?? '',
      localPadrao: entity.localPadrao ?? '',
      diaSemana: entity.diaSemana?.toString() ?? '',
      horarioPadrao: entity.horarioPadrao ?? '',
      duracaoMinutos: entity.duracaoMinutos,
      valorMensal: entity.valorMensal.value,
      valorAvulso: entity.valorAvulso.value,
      limiteJogadores: entity.limiteJogadores,
      criadoPor: entity.criadoPor,
      permiteConvidados: entity.permiteConvidados,
      exigeAprovacaoExternos: entity.exigeAprovacaoExternos,
      permiteRanking: entity.permiteRanking,
      permiteEvolucaoCartinha: entity.permiteEvolucaoCartinha,
      ativo: entity.ativo,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt ?? entity.createdAt,
    );
  }

  final String id;
  final String nome;
  final String descricao;
  final String? fotoUrl;
  final String cidade;
  final String localPadrao;
  final String diaSemana;
  final String horarioPadrao;
  final int duracaoMinutos;
  final double valorMensal;
  final double valorAvulso;
  final int limiteJogadores;
  final String criadoPor;
  final bool permiteConvidados;
  final bool exigeAprovacaoExternos;
  final bool permiteRanking;
  final bool permiteEvolucaoCartinha;
  final bool ativo;
  final DateTime createdAt;
  final DateTime updatedAt;

  Grupo toEntity() => Grupo(
        id: id,
        nome: nome,
        descricao: descricao,
        fotoUrl: fotoUrl,
        cidade: cidade,
        localPadrao: localPadrao,
        diaSemana: diaSemana,
        horarioPadrao: horarioPadrao,
        duracaoMinutos: duracaoMinutos,
        valorMensal: valorMensal,
        valorAvulso: valorAvulso,
        limiteJogadores: limiteJogadores,
        criadoPor: criadoPor,
        permiteConvidados: permiteConvidados,
        exigeAprovacaoExternos: exigeAprovacaoExternos,
        permiteRanking: permiteRanking,
        permiteEvolucaoCartinha: permiteEvolucaoCartinha,
        ativo: ativo,
        createdAt: createdAt,
        updatedAt: updatedAt,
      );
}
