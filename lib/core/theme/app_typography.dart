import 'package:flutter/material.dart';

class AppTypography {
  const AppTypography._();

  static const titleLarge = TextStyle(
    fontFamily: 'Lexend',
    fontSize: 24,
    height: 32 / 24,
    fontWeight: FontWeight.w700,
  );

  static const titleMedium = TextStyle(
    fontFamily: 'Lexend',
    fontSize: 20,
    height: 28 / 20,
    fontWeight: FontWeight.w700,
  );

  static const body = TextStyle(
    fontFamily: 'Inter',
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w400,
  );

  static const caption = TextStyle(
    fontFamily: 'Inter',
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w500,
  );

  static const badge = TextStyle(
    fontFamily: 'Lexend',
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w800,
    letterSpacing: 0,
  );

  static const overall = TextStyle(
    fontFamily: 'Lexend',
    fontSize: 40,
    height: 48 / 40,
    fontWeight: FontWeight.w800,
  );

  static const brand = TextStyle(
    fontFamily: 'Lexend',
    fontSize: 40,
    height: 48 / 40,
    fontWeight: FontWeight.w900,
    fontStyle: FontStyle.italic,
    letterSpacing: 1.6,
  );
}
