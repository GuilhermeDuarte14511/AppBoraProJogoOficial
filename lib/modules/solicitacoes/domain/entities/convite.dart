import 'package:equatable/equatable.dart';

class Convite extends Equatable {
  Convite({
    required this.id,
    this.grupoId,
    this.partidaId,
    required this.codigo,
    this.telefone,
    this.email,
    required this.criadoPor,
    this.usadoPor,
    required this.usado,
    this.expiraEm,
    required this.createdAt,
  }) {
    if (codigo.trim().isEmpty) {
      throw ArgumentError.value(codigo, 'codigo', 'codigo cannot be empty.');
    }
    if ((grupoId == null || grupoId!.trim().isEmpty) && (partidaId == null || partidaId!.trim().isEmpty)) {
      throw ArgumentError('Convite must have grupoId or partidaId.');
    }
  }

  final String id;
  final String? grupoId;
  final String? partidaId;
  final String codigo;
  final String? telefone;
  final String? email;
  final String criadoPor;
  final String? usadoPor;
  final bool usado;
  final DateTime? expiraEm;
  final DateTime createdAt;

  bool get expirado => expiraEm != null && DateTime.now().isAfter(expiraEm!);
  bool get valido => !usado && !expirado;

  Convite marcarComoUsado(String usuarioId) => copyWith(usado: true, usadoPor: usuarioId);

  Convite copyWith({
    String? id,
    String? grupoId,
    String? partidaId,
    String? codigo,
    String? telefone,
    String? email,
    String? criadoPor,
    String? usadoPor,
    bool? usado,
    DateTime? expiraEm,
    DateTime? createdAt,
  }) {
    return Convite(
      id: id ?? this.id,
      grupoId: grupoId ?? this.grupoId,
      partidaId: partidaId ?? this.partidaId,
      codigo: codigo ?? this.codigo,
      telefone: telefone ?? this.telefone,
      email: email ?? this.email,
      criadoPor: criadoPor ?? this.criadoPor,
      usadoPor: usadoPor ?? this.usadoPor,
      usado: usado ?? this.usado,
      expiraEm: expiraEm ?? this.expiraEm,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [id, grupoId, partidaId, codigo, telefone, email, criadoPor, usadoPor, usado, expiraEm, createdAt];
}
