import 'package:equatable/equatable.dart';

import '../../../../core/enums/skill_jogador_enum.dart';
import '../../../../core/value_objects/overall.dart';
import '../../../../core/value_objects/skill_value.dart';

class HistoricoOverall extends Equatable {
  HistoricoOverall({
    required this.id,
    required this.usuarioId,
    required this.partidaId,
    required Object overallAnterior,
    required Object overallNovo,
    this.skillAlterada,
    Object? valorAnterior,
    Object? valorNovo,
    required this.motivo,
    required this.createdAt,
  })  : overallAnterior = _overall(overallAnterior),
        overallNovo = _overall(overallNovo),
        valorAnterior = valorAnterior == null ? null : _skill(valorAnterior),
        valorNovo = valorNovo == null ? null : _skill(valorNovo);

  final String id;
  final String usuarioId;
  final String? partidaId;
  final Overall overallAnterior;
  final Overall overallNovo;
  final SkillJogadorEnum? skillAlterada;
  final SkillValue? valorAnterior;
  final SkillValue? valorNovo;
  final String motivo;
  final DateTime createdAt;

  int get variacaoOverall => overallNovo.value - overallAnterior.value;
  bool get evoluiu => variacaoOverall > 0;
  bool get regrediu => variacaoOverall < 0;

  HistoricoOverall copyWith({
    String? id,
    String? usuarioId,
    String? partidaId,
    Object? overallAnterior,
    Object? overallNovo,
    SkillJogadorEnum? skillAlterada,
    Object? valorAnterior,
    Object? valorNovo,
    String? motivo,
    DateTime? createdAt,
  }) {
    return HistoricoOverall(
      id: id ?? this.id,
      usuarioId: usuarioId ?? this.usuarioId,
      partidaId: partidaId ?? this.partidaId,
      overallAnterior: overallAnterior ?? this.overallAnterior,
      overallNovo: overallNovo ?? this.overallNovo,
      skillAlterada: skillAlterada ?? this.skillAlterada,
      valorAnterior: valorAnterior ?? this.valorAnterior,
      valorNovo: valorNovo ?? this.valorNovo,
      motivo: motivo ?? this.motivo,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  static Overall _overall(Object value) => value is Overall ? value : Overall(value as int);

  static SkillValue _skill(Object value) => value is SkillValue ? value : SkillValue(value as int);

  @override
  List<Object?> get props => [
        id,
        usuarioId,
        partidaId,
        overallAnterior,
        overallNovo,
        skillAlterada,
        valorAnterior,
        valorNovo,
        motivo,
        createdAt,
      ];
}
