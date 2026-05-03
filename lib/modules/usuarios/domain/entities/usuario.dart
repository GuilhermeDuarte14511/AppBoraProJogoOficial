import 'package:equatable/equatable.dart';

import '../../../../core/enums/nivel_carta_enum.dart';
import '../../../../core/enums/pe_dominante_enum.dart';
import '../../../../core/enums/posicao_jogador_enum.dart';

class Usuario extends Equatable {
  Usuario({
    required this.id,
    required this.authId,
    required this.nome,
    String? apelido,
    this.email,
    this.telefone,
    this.fotoUrl,
    this.cidade,
    PosicaoJogadorEnum? posicaoPrincipal,
    required this.posicoesSecundarias,
    this.peDominante,
    this.nivelTecnicoInicial,
    required this.numeroCamisa,
    required this.ativo,
    required this.createdAt,
    required this.updatedAt,
    this.overall = 70,
    this.nivelCarta = NivelCartaEnum.prata,
  })  : apelido = apelido ?? nome,
        posicaoPrincipal = posicaoPrincipal ?? PosicaoJogadorEnum.coringa {
    if (authId.trim().isEmpty) {
      throw ArgumentError.value(authId, 'authId', 'authId cannot be empty.');
    }
    if (nome.trim().isEmpty) {
      throw ArgumentError.value(nome, 'nome', 'nome cannot be empty.');
    }
    final camisa = numeroCamisa;
    if (camisa != null && (camisa < 1 || camisa > 99)) {
      throw ArgumentError.value(camisa, 'numeroCamisa', 'numeroCamisa must be between 1 and 99.');
    }
  }

  final String id;
  final String authId;
  final String nome;
  final String apelido;
  final String? email;
  final String? telefone;
  final String? fotoUrl;
  final String? cidade;
  final PosicaoJogadorEnum posicaoPrincipal;
  final List<PosicaoJogadorEnum> posicoesSecundarias;
  final PeDominanteEnum? peDominante;
  final int? nivelTecnicoInicial;
  final int? numeroCamisa;
  final bool ativo;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final int overall;
  final NivelCartaEnum nivelCarta;

  String get nomeExibicao => apelido.trim().isNotEmpty ? apelido : nome;

  bool get perfilCompleto {
    return nome.trim().isNotEmpty && cidade != null && posicaoPrincipal != PosicaoJogadorEnum.coringa && peDominante != null;
  }

  Usuario ativar() => copyWith(ativo: true, updatedAt: DateTime.now());

  Usuario desativar() => copyWith(ativo: false, updatedAt: DateTime.now());

  Usuario atualizarPerfil({
    String? nome,
    String? apelido,
    String? telefone,
    String? fotoUrl,
    String? cidade,
    PosicaoJogadorEnum? posicaoPrincipal,
    List<PosicaoJogadorEnum>? posicoesSecundarias,
    PeDominanteEnum? peDominante,
    int? nivelTecnicoInicial,
    int? numeroCamisa,
  }) {
    return copyWith(
      nome: nome,
      apelido: apelido,
      telefone: telefone,
      fotoUrl: fotoUrl,
      cidade: cidade,
      posicaoPrincipal: posicaoPrincipal,
      posicoesSecundarias: posicoesSecundarias,
      peDominante: peDominante,
      nivelTecnicoInicial: nivelTecnicoInicial,
      numeroCamisa: numeroCamisa,
      updatedAt: DateTime.now(),
    );
  }

  Usuario copyWith({
    String? id,
    String? authId,
    String? nome,
    String? apelido,
    String? email,
    String? telefone,
    String? fotoUrl,
    String? cidade,
    PosicaoJogadorEnum? posicaoPrincipal,
    List<PosicaoJogadorEnum>? posicoesSecundarias,
    PeDominanteEnum? peDominante,
    int? nivelTecnicoInicial,
    int? numeroCamisa,
    bool? ativo,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? overall,
    NivelCartaEnum? nivelCarta,
  }) {
    return Usuario(
      id: id ?? this.id,
      authId: authId ?? this.authId,
      nome: nome ?? this.nome,
      apelido: apelido ?? this.apelido,
      email: email ?? this.email,
      telefone: telefone ?? this.telefone,
      fotoUrl: fotoUrl ?? this.fotoUrl,
      cidade: cidade ?? this.cidade,
      posicaoPrincipal: posicaoPrincipal ?? this.posicaoPrincipal,
      posicoesSecundarias: posicoesSecundarias ?? this.posicoesSecundarias,
      peDominante: peDominante ?? this.peDominante,
      nivelTecnicoInicial: nivelTecnicoInicial ?? this.nivelTecnicoInicial,
      numeroCamisa: numeroCamisa ?? this.numeroCamisa,
      ativo: ativo ?? this.ativo,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      overall: overall ?? this.overall,
      nivelCarta: nivelCarta ?? this.nivelCarta,
    );
  }

  @override
  List<Object?> get props => [
        id,
        authId,
        nome,
        apelido,
        email,
        telefone,
        fotoUrl,
        cidade,
        posicaoPrincipal,
        posicoesSecundarias,
        peDominante,
        nivelTecnicoInicial,
        numeroCamisa,
        ativo,
        createdAt,
        updatedAt,
        overall,
        nivelCarta,
      ];
}
