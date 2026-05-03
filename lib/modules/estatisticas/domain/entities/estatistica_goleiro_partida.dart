import 'package:equatable/equatable.dart';

class EstatisticaGoleiroPartida extends Equatable {
  EstatisticaGoleiroPartida({
    required this.id,
    required this.partidaId,
    required this.usuarioId,
    this.timePartidaId,
    required this.golsSofridos,
    required this.defesasImportantes,
    required this.semSofrerGol,
    required this.assistencias,
    required this.venceu,
    this.nota,
    required this.cartaoAmarelo,
    required this.cartaoVermelho,
    required this.melhorDaPartida,
    this.observacao,
    required this.createdAt,
  }) {
    _validateNonNegative(golsSofridos, 'golsSofridos');
    _validateNonNegative(defesasImportantes, 'defesasImportantes');
    _validateNonNegative(assistencias, 'assistencias');
    _validateNota(nota);
  }

  final String id;
  final String partidaId;
  final String usuarioId;
  final String? timePartidaId;
  final int golsSofridos;
  final int defesasImportantes;
  final bool semSofrerGol;
  final int assistencias;
  final bool venceu;
  final double? nota;
  final bool cartaoAmarelo;
  final bool cartaoVermelho;
  final bool melhorDaPartida;
  final String? observacao;
  final DateTime createdAt;

  EstatisticaGoleiroPartida adicionarDefesaImportante() => copyWith(defesasImportantes: defesasImportantes + 1);

  EstatisticaGoleiroPartida removerDefesaImportante() {
    return copyWith(defesasImportantes: defesasImportantes > 0 ? defesasImportantes - 1 : 0);
  }

  EstatisticaGoleiroPartida adicionarGolSofrido() => copyWith(golsSofridos: golsSofridos + 1, semSofrerGol: false);

  EstatisticaGoleiroPartida removerGolSofrido() {
    final novoValor = golsSofridos > 0 ? golsSofridos - 1 : 0;
    return copyWith(golsSofridos: novoValor, semSofrerGol: novoValor == 0);
  }

  EstatisticaGoleiroPartida definirNota(double nota) => copyWith(nota: nota);

  EstatisticaGoleiroPartida marcarMelhorDaPartida() => copyWith(melhorDaPartida: true);

  EstatisticaGoleiroPartida copyWith({
    String? id,
    String? partidaId,
    String? usuarioId,
    String? timePartidaId,
    int? golsSofridos,
    int? defesasImportantes,
    bool? semSofrerGol,
    int? assistencias,
    bool? venceu,
    double? nota,
    bool? cartaoAmarelo,
    bool? cartaoVermelho,
    bool? melhorDaPartida,
    String? observacao,
    DateTime? createdAt,
  }) {
    return EstatisticaGoleiroPartida(
      id: id ?? this.id,
      partidaId: partidaId ?? this.partidaId,
      usuarioId: usuarioId ?? this.usuarioId,
      timePartidaId: timePartidaId ?? this.timePartidaId,
      golsSofridos: golsSofridos ?? this.golsSofridos,
      defesasImportantes: defesasImportantes ?? this.defesasImportantes,
      semSofrerGol: semSofrerGol ?? this.semSofrerGol,
      assistencias: assistencias ?? this.assistencias,
      venceu: venceu ?? this.venceu,
      nota: nota ?? this.nota,
      cartaoAmarelo: cartaoAmarelo ?? this.cartaoAmarelo,
      cartaoVermelho: cartaoVermelho ?? this.cartaoVermelho,
      melhorDaPartida: melhorDaPartida ?? this.melhorDaPartida,
      observacao: observacao ?? this.observacao,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  static void _validateNonNegative(int value, String field) {
    if (value < 0) throw ArgumentError.value(value, field, '$field cannot be negative.');
  }

  static void _validateNota(double? value) {
    if (value != null && (value < 0 || value > 10)) {
      throw ArgumentError.value(value, 'nota', 'nota must be between 0 and 10.');
    }
  }

  @override
  List<Object?> get props => [
        id,
        partidaId,
        usuarioId,
        timePartidaId,
        golsSofridos,
        defesasImportantes,
        semSofrerGol,
        assistencias,
        venceu,
        nota,
        cartaoAmarelo,
        cartaoVermelho,
        melhorDaPartida,
        observacao,
        createdAt,
      ];
}
