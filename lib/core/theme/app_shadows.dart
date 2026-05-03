import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppShadows {
  const AppShadows._();

  static const neon = [
    BoxShadow(
      color: Color(0x663C4D00),
      blurRadius: 22,
      spreadRadius: 2,
      offset: Offset(0, 8),
    ),
  ];

  static const card = [
    BoxShadow(
      color: Colors.black38,
      blurRadius: 18,
      offset: Offset(0, 10),
    ),
  ];

  static const gold = [
    BoxShadow(
      color: AppColors.gold,
      blurRadius: 16,
      spreadRadius: -6,
    ),
  ];
}
