import 'package:equatable/equatable.dart';

class SkillValue extends Equatable {
  const SkillValue(this.value)
      : assert(value >= 0 && value <= 99, 'Skill value must be between 0 and 99.');

  final int value;

  SkillValue increase(int amount) => SkillValue((value + amount).clamp(0, 99).toInt());

  SkillValue decrease(int amount) => SkillValue((value - amount).clamp(0, 99).toInt());

  @override
  List<Object?> get props => [value];

  @override
  String toString() => value.toString();
}
