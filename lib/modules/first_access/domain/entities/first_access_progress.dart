import '../../../../core/enums/onboarding_status_enum.dart';

class FirstAccessProgress {
  const FirstAccessProgress({
    required this.usuarioId,
    required this.status,
    this.startedAt,
    this.completedAt,
  });

  final String usuarioId;
  final OnboardingStatusEnum status;
  final DateTime? startedAt;
  final DateTime? completedAt;

  FirstAccessProgress copyWith({
    String? usuarioId,
    OnboardingStatusEnum? status,
    DateTime? startedAt,
    DateTime? completedAt,
  }) {
    return FirstAccessProgress(
      usuarioId: usuarioId ?? this.usuarioId,
      status: status ?? this.status,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}
