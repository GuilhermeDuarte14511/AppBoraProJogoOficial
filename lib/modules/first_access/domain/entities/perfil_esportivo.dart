import '../../../../core/enums/pe_dominante_enum.dart';
import '../../../../core/enums/posicao_jogador_enum.dart';

class PerfilEsportivo {
  const PerfilEsportivo({
    required this.usuarioId,
    required this.nomeExibicao,
    this.apelido,
    this.fotoUrl,
    this.cidade,
    required this.posicaoPrincipal,
    required this.peDominante,
    this.numeroCamisa,
  });

  final String usuarioId;
  final String nomeExibicao;
  final String? apelido;
  final String? fotoUrl;
  final String? cidade;
  final PosicaoJogadorEnum posicaoPrincipal;
  final PeDominanteEnum peDominante;
  final int? numeroCamisa;

  String get nomeCartinha =>
      apelido?.trim().isNotEmpty == true ? apelido!.trim() : nomeExibicao;

  PerfilEsportivo copyWith({
    String? usuarioId,
    String? nomeExibicao,
    String? apelido,
    String? fotoUrl,
    String? cidade,
    PosicaoJogadorEnum? posicaoPrincipal,
    PeDominanteEnum? peDominante,
    int? numeroCamisa,
  }) {
    return PerfilEsportivo(
      usuarioId: usuarioId ?? this.usuarioId,
      nomeExibicao: nomeExibicao ?? this.nomeExibicao,
      apelido: apelido ?? this.apelido,
      fotoUrl: fotoUrl ?? this.fotoUrl,
      cidade: cidade ?? this.cidade,
      posicaoPrincipal: posicaoPrincipal ?? this.posicaoPrincipal,
      peDominante: peDominante ?? this.peDominante,
      numeroCamisa: numeroCamisa ?? this.numeroCamisa,
    );
  }
}
