import "../../../../core/enums/buscar_partidas_enums.dart";
import 'partida_publica.dart';

class FiltroBuscaPartidas {
  final String? termoBusca;
  final double distanciaMaximaKm;
  final List<TipoPartidaEnum> tiposPartida;
  final List<TipoPisoEnum> tiposPiso;
  final List<PeriodoPartidaEnum> periodos;
  final List<NivelTecnicoPartidaEnum> niveisTecnicos;
  final Money precoMinimo;
  final Money precoMaximo;
  final DateTime? dataInicio;
  final DateTime? dataFim;
  final OrdenacaoPartidaEnum ordenacao;

  const FiltroBuscaPartidas({
    this.termoBusca,
    this.distanciaMaximaKm = 15.0,
    this.tiposPartida = const [],
    this.tiposPiso = const [],
    this.periodos = const [],
    this.niveisTecnicos = const [],
    this.precoMinimo = const Money(0),
    this.precoMaximo = const Money(100),
    this.dataInicio,
    this.dataFim,
    this.ordenacao = OrdenacaoPartidaEnum.proximidade,
  });

  bool get possuiTermoBusca => termoBusca != null && termoBusca!.isNotEmpty;
  bool get possuiFiltrosAtivos => quantidadeFiltrosAtivos > 0;
  int get quantidadeFiltrosAtivos => tiposPartida.length + tiposPiso.length + periodos.length + niveisTecnicos.length;
  bool get filtraPreco => precoMinimo.value > 0 || precoMaximo.value < 100;
  bool get filtraDistancia => distanciaMaximaKm != 15.0;

  FiltroBuscaPartidas limpar() => const FiltroBuscaPartidas();
  
  FiltroBuscaPartidas atualizarTermo(String termo) => copiarCom(termoBusca: termo);
  FiltroBuscaPartidas atualizarDistancia(double dist) => copiarCom(distanciaMaximaKm: dist);
  FiltroBuscaPartidas alternarTipoPiso(TipoPisoEnum piso) {
    final novos = List<TipoPisoEnum>.from(tiposPiso);
    novos.contains(piso) ? novos.remove(piso) : novos.add(piso);
    return copiarCom(tiposPiso: novos);
  }

  FiltroBuscaPartidas copiarCom({
    String? termoBusca,
    double? distanciaMaximaKm,
    List<TipoPartidaEnum>? tiposPartida,
    List<TipoPisoEnum>? tiposPiso,
    List<PeriodoPartidaEnum>? periodos,
    List<NivelTecnicoPartidaEnum>? niveisTecnicos,
    Money? precoMinimo,
    Money? precoMaximo,
    DateTime? dataInicio,
    DateTime? dataFim,
    OrdenacaoPartidaEnum? ordenacao,
  }) {
    return FiltroBuscaPartidas(
      termoBusca: termoBusca ?? this.termoBusca,
      distanciaMaximaKm: distanciaMaximaKm ?? this.distanciaMaximaKm,
      tiposPartida: tiposPartida ?? this.tiposPartida,
      tiposPiso: tiposPiso ?? this.tiposPiso,
      periodos: periodos ?? this.periodos,
      niveisTecnicos: niveisTecnicos ?? this.niveisTecnicos,
      precoMinimo: precoMinimo ?? this.precoMinimo,
      precoMaximo: precoMaximo ?? this.precoMaximo,
      dataInicio: dataInicio ?? this.dataInicio,
      dataFim: dataFim ?? this.dataFim,
      ordenacao: ordenacao ?? this.ordenacao,
    );
  }
}

class BuscaPartidasResultado {
  final List<PartidaPublica> partidas;
  final FiltroBuscaPartidas filtroAplicado;
  final int totalEncontrado;
  final DateTime searchedAt;

  const BuscaPartidasResultado({required this.partidas, required this.filtroAplicado, required this.totalEncontrado, required this.searchedAt});

  bool get vazio => partidas.isEmpty;
  bool get possuiResultados => partidas.isNotEmpty;
}