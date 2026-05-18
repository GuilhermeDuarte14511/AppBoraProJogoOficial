import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:bora_jogo/modules/buscar_partidas/domain/entities/filtro_busca_partidas.dart';
import 'package:bora_jogo/modules/buscar_partidas/domain/entities/partida_publica.dart';
import 'package:bora_jogo/modules/buscar_partidas/infrastructure/datasources/buscar_partidas_datasource.dart';
import 'package:bora_jogo/modules/buscar_partidas/infrastructure/datasources/buscar_partidas_local_datasource.dart';
import 'package:bora_jogo/modules/buscar_partidas/infrastructure/models/models.dart';
import 'package:bora_jogo/modules/buscar_partidas/infrastructure/repositories/buscar_partidas_repository_impl.dart';

class MockBuscarPartidasDataSource extends Mock implements BuscarPartidasDataSource {}
class MockBuscarPartidasLocalDataSource extends Mock implements BuscarPartidasLocalDataSource {}

void main() {
  late BuscarPartidasRepositoryImpl repository;
  late MockBuscarPartidasDataSource mockDataSource;
  late MockBuscarPartidasLocalDataSource mockLocalDataSource;

  setUp(() {
    mockDataSource = MockBuscarPartidasDataSource();
    mockLocalDataSource = MockBuscarPartidasLocalDataSource();
    repository = BuscarPartidasRepositoryImpl(mockDataSource, mockLocalDataSource);
    
    registerFallbackValue(FiltroBuscaPartidas());
    
    // Mock default behavior for LocalDataSource
    when(() => mockLocalDataSource.cachePartidas(any())).thenAnswer((_) async {});
    when(() => mockLocalDataSource.getCachedPartidas(any())).thenAnswer((_) async => <PartidaPublicaModel>[]);
  });

  final tFiltro = FiltroBuscaPartidas(distanciaMaximaKm: 10.0, precoMaximo: Money(50));
  final tModels = <PartidaPublicaModel>[
    PartidaPublicaModel(
      id: '123',
      titulo: 'Futebol com amigos',
      descricao: '',
      tipoPartida: 'FUTEBOL_CAMPO',
      tipoPiso: 'GRAMA_SINTETICA',
      periodo: 'NOITE',
      nivelTecnico: 'INICIANTE',
      local: null,
      dataHoraInicio: DateTime.now(),
      vagasTotais: 14,
      vagasOcupadas: 10,
      valorPorJogador: 20.0,
      status: 'ABERTA',
      distanciaKmMock: null,
      dataHoraFim: null,
      avaliacao: null,
      destaque: false,
      patrocinada: false,
      permiteEntradaDireta: true,
      badges: const [],
      createdAt: DateTime.now(),
    )
  ];

  test('Deve buscar partidas usando o DataSource e converter para Entidades com Sucesso', () async {
    // Arrange
    when(() => mockDataSource.buscarPartidas(any()))
        .thenAnswer((_) async => tModels);

    // Act
    final result = await repository.buscarPartidas(tFiltro);

    // Assert
    expect(result.isRight(), true);
    final data = result.fold((l) => null, (r) => r);
    expect(data?.partidas.length, 1);
    expect(data?.partidas.first.id, '123');
    verify(() => mockDataSource.buscarPartidas(tFiltro)).called(1);
    verifyNoMoreInteractions(mockDataSource);
  });

  test('Deve retornar falha silenciosamente caso o DataSource dispare exception', () async {
    // Arrange
    when(() => mockDataSource.buscarPartidas(any()))
        .thenThrow(Exception('Falha de banco'));

    // Act
    final result = await repository.buscarPartidas(tFiltro);

    // Assert
    expect(result.isLeft(), true);
    expect(result.fold((l) => l.message, (r) => null) != null, true);
    verify(() => mockDataSource.buscarPartidas(tFiltro)).called(1);
  });
}
