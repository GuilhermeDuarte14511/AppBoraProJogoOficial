class Distancia {
  final double km;
  const Distancia._(this.km);

  factory Distancia.fromKm(double km) {
    if (km < 0) throw ArgumentError('Distância não pode ser negativa');
    return Distancia._(km);
  }

  factory Distancia.zero() => const Distancia._(0);

  int get metros => (km * 1000).toInt();

  String get textoFormatado {
    if (km < 1) {
      return 'a  m';
    }
    return 'a  km';
  }
}