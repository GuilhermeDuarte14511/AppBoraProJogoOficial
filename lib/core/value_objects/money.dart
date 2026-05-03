import 'package:equatable/equatable.dart';

class Money extends Equatable {
  const Money(this.value) : assert(value >= 0, 'Money cannot be negative.');

  factory Money.zero() => const Money(0);

  final double value;

  Money add(Money other) => Money(value + other.value);

  Money subtract(Money other, {bool allowNegative = false}) {
    final result = value - other.value;
    if (!allowNegative && result < 0) {
      throw ArgumentError.value(result, 'result', 'Money cannot be negative.');
    }

    return Money(result);
  }

  bool get isZero => value == 0;
  bool get isPositive => value > 0;

  String toStringAsFixed(int fractionDigits) => value.toStringAsFixed(fractionDigits);

  @override
  List<Object?> get props => [value];

  @override
  String toString() => value.toStringAsFixed(2);
}
