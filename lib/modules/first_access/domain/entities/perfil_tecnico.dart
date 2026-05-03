import '../../../../core/enums/nivel_tecnico_enum.dart';
import '../../../../core/enums/tipo_jogador_enum.dart';

class PerfilTecnico {
  const PerfilTecnico({
    required this.usuarioId,
    required this.nivelTecnico,
    required this.tipoJogador,
    this.estilosDeJogo = const [],
  });

  final String usuarioId;
  final NivelTecnicoEnum nivelTecnico;
  final TipoJogadorEnum tipoJogador;
  final List<String> estilosDeJogo;

  PerfilTecnico copyWith({
    String? usuarioId,
    NivelTecnicoEnum? nivelTecnico,
    TipoJogadorEnum? tipoJogador,
    List<String>? estilosDeJogo,
  }) {
    return PerfilTecnico(
      usuarioId: usuarioId ?? this.usuarioId,
      nivelTecnico: nivelTecnico ?? this.nivelTecnico,
      tipoJogador: tipoJogador ?? this.tipoJogador,
      estilosDeJogo: estilosDeJogo ?? this.estilosDeJogo,
    );
  }
}
