import 'package:equatable/equatable.dart';

import '../../../../core/enums/nivel_carta_enum.dart';
import '../../../../core/enums/skill_jogador_enum.dart';
import '../../../../core/value_objects/overall.dart';
import '../../../../core/value_objects/skill_value.dart';

class JogadorSkills extends Equatable {
  JogadorSkills({
    required this.id,
    required this.usuarioId,
    required Object ritmo,
    required Object finalizacao,
    required Object passe,
    required Object drible,
    required Object defesa,
    required Object fisico,
    Object? reflexo,
    Object? posicionamento,
    Object? saidaBola,
    Object? agilidade,
    required Object overall,
    NivelCartaEnum? nivelCarta,
    DateTime? updatedAt,
  })  : ritmo = _skill(ritmo),
        finalizacao = _skill(finalizacao),
        passe = _skill(passe),
        drible = _skill(drible),
        defesa = _skill(defesa),
        fisico = _skill(fisico),
        reflexo = reflexo == null ? null : _skill(reflexo),
        posicionamento = posicionamento == null ? null : _skill(posicionamento),
        saidaBola = saidaBola == null ? null : _skill(saidaBola),
        agilidade = agilidade == null ? null : _skill(agilidade),
        overall = _overall(overall),
        updatedAt = updatedAt ?? DateTime.now(),
        nivelCarta = nivelCarta ?? _overall(overall).nivelCarta {
    if (usuarioId.trim().isEmpty) {
      throw ArgumentError.value(usuarioId, 'usuarioId', 'usuarioId cannot be empty.');
    }
  }

  final String id;
  final String usuarioId;
  final SkillValue ritmo;
  final SkillValue finalizacao;
  final SkillValue passe;
  final SkillValue drible;
  final SkillValue defesa;
  final SkillValue fisico;
  final SkillValue? reflexo;
  final SkillValue? posicionamento;
  final SkillValue? saidaBola;
  final SkillValue? agilidade;
  final Overall overall;
  final NivelCartaEnum nivelCarta;
  final DateTime updatedAt;

  bool get isGoleiroSkills => reflexo != null && posicionamento != null && saidaBola != null && agilidade != null;

  Map<SkillJogadorEnum, SkillValue> get skillsLinha => {
        SkillJogadorEnum.ritmo: ritmo,
        SkillJogadorEnum.finalizacao: finalizacao,
        SkillJogadorEnum.passe: passe,
        SkillJogadorEnum.drible: drible,
        SkillJogadorEnum.defesa: defesa,
        SkillJogadorEnum.fisico: fisico,
      };

  Map<SkillJogadorEnum, SkillValue> get skillsGoleiro => {
        SkillJogadorEnum.reflexo: reflexo ?? const SkillValue(0),
        SkillJogadorEnum.posicionamento: posicionamento ?? const SkillValue(0),
        SkillJogadorEnum.saidaBola: saidaBola ?? const SkillValue(0),
        SkillJogadorEnum.passe: passe,
        SkillJogadorEnum.agilidade: agilidade ?? const SkillValue(0),
        SkillJogadorEnum.fisico: fisico,
      };

  JogadorSkills atualizarSkill(SkillJogadorEnum skill, int novoValor) {
    final value = SkillValue(novoValor);
    return switch (skill) {
      SkillJogadorEnum.ritmo => copyWith(ritmo: value),
      SkillJogadorEnum.finalizacao => copyWith(finalizacao: value),
      SkillJogadorEnum.passe => copyWith(passe: value),
      SkillJogadorEnum.drible => copyWith(drible: value),
      SkillJogadorEnum.defesa => copyWith(defesa: value),
      SkillJogadorEnum.fisico => copyWith(fisico: value),
      SkillJogadorEnum.reflexo => copyWith(reflexo: value),
      SkillJogadorEnum.posicionamento => copyWith(posicionamento: value),
      SkillJogadorEnum.saidaBola => copyWith(saidaBola: value),
      SkillJogadorEnum.agilidade => copyWith(agilidade: value),
    };
  }

  JogadorSkills copyWith({
    String? id,
    String? usuarioId,
    Object? ritmo,
    Object? finalizacao,
    Object? passe,
    Object? drible,
    Object? defesa,
    Object? fisico,
    Object? reflexo,
    Object? posicionamento,
    Object? saidaBola,
    Object? agilidade,
    Object? overall,
    NivelCartaEnum? nivelCarta,
    DateTime? updatedAt,
  }) {
    return JogadorSkills(
      id: id ?? this.id,
      usuarioId: usuarioId ?? this.usuarioId,
      ritmo: ritmo ?? this.ritmo,
      finalizacao: finalizacao ?? this.finalizacao,
      passe: passe ?? this.passe,
      drible: drible ?? this.drible,
      defesa: defesa ?? this.defesa,
      fisico: fisico ?? this.fisico,
      reflexo: reflexo ?? this.reflexo,
      posicionamento: posicionamento ?? this.posicionamento,
      saidaBola: saidaBola ?? this.saidaBola,
      agilidade: agilidade ?? this.agilidade,
      overall: overall ?? this.overall,
      nivelCarta: nivelCarta ?? this.nivelCarta,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  static SkillValue _skill(Object value) {
    if (value is SkillValue) return value;
    if (value is int) return SkillValue(value);
    throw ArgumentError.value(value, 'skill', 'Skill must be SkillValue or int.');
  }

  static Overall _overall(Object value) {
    if (value is Overall) return value;
    if (value is int) return Overall(value);
    throw ArgumentError.value(value, 'overall', 'Overall must be Overall or int.');
  }

  @override
  List<Object?> get props => [
        id,
        usuarioId,
        ritmo,
        finalizacao,
        passe,
        drible,
        defesa,
        fisico,
        reflexo,
        posicionamento,
        saidaBola,
        agilidade,
        overall,
        nivelCarta,
        updatedAt,
      ];
}
