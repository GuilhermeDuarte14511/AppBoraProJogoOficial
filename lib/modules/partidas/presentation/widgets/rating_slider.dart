import 'package:flutter/material.dart';

class RatingSlider extends StatelessWidget {
  const RatingSlider({required this.value, this.onChanged, super.key});

  final double value;
  final ValueChanged<double>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Slider(value: value, min: 0, max: 10, divisions: 20, label: value.toStringAsFixed(1), onChanged: onChanged);
  }
}
