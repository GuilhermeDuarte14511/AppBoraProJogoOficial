import 'package:equatable/equatable.dart';

import '../enums/nivel_carta_enum.dart';

class Overall extends Equatable {
  const Overall(this.value)
      : assert(value >= 0 && value <= 99, 'Overall must be between 0 and 99.');

  final int value;

  NivelCartaEnum get nivelCarta {
    if (value >= 93) return NivelCartaEnum.lendario;
    if (value >= 85) return NivelCartaEnum.especial;
    if (value >= 75) return NivelCartaEnum.ouro;
    if (value >= 60) return NivelCartaEnum.prata;
    return NivelCartaEnum.bronze;
  }

  bool get isElite => value >= 85;
  bool get isLendario => value >= 93;

  @override
  List<Object?> get props => [value];

  @override
  String toString() => value.toString();
}
