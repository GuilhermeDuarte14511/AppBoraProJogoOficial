import 'package:equatable/equatable.dart';

class UserProfileRegistration extends Equatable {
  const UserProfileRegistration({
    required this.nome,
    required this.email,
    this.telefone,
    this.cidade = 'Não informado',
    this.posicaoPrincipal = 'ATA',
    this.peDominante = 'direito',
    this.nivelTecnicoInicial = 70,
    this.overall = 70,
    this.nivelCarta = 'prata',
  });

  final String nome;
  final String email;
  final String? telefone;
  final String cidade;
  final String posicaoPrincipal;
  final String peDominante;
  final int nivelTecnicoInicial;
  final int overall;
  final String nivelCarta;

  String get apelido {
    final trimmed = nome.trim();
    if (trimmed.isEmpty) return 'Jogador';
    return trimmed.split(RegExp(r'\s+')).first;
  }

  @override
  List<Object?> get props => [
    nome,
    email,
    telefone,
    cidade,
    posicaoPrincipal,
    peDominante,
    nivelTecnicoInicial,
    overall,
    nivelCarta,
  ];
}
