import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:fpdart/fpdart.dart';
import 'package:bora_jogo/core/errors/failure.dart';
import 'package:bora_jogo/modules/buscar_partidas/domain/entities/filtro_busca_partidas.dart';
import 'package:bora_jogo/modules/buscar_partidas/domain/entities/partida_publica.dart';
import 'package:bora_jogo/modules/buscar_partidas/domain/repositories/buscar_partidas_repository.dart';
import 'package:bora_jogo/modules/buscar_partidas/domain/usecases/buscar_partidas_usecase.dart';

class MockBuscarPartidasRepository extends Mock implements BuscarPartidasRepository {}

void main() {
  late BuscarPartidasUseCase usecase;
  late MockBuscarPartidasRepository mockRepository;

  setUp(() {
    mockRepository = MockBuscarPartidasRepository();
    usecase = BuscarPartidasUseCase(mockRepository);
    
    // Fallback registration para classes no Mocktail
    registerFallbackValue(FiltroBuscaPartidas());
  });

  final tFiltro = FiltroBuscaPartidas(distanciaMaximaKm: 10.0, precoMaximo: Money(50));
  final tResultado = BuscaPartidasResultado(
    partidas: const [],
    filtroAplicado: tFiltro,
    totalEncontrado: 0,
    searchedAt: DateTime.now(),
  );

  test('Deve buscar partidas com sucesso a partir do repository', () async {
    // Arrange
    when(() => mockRepository.buscarPartidas(any()))
        .thenAnswer((_) async => Right(tResultado));

    // Act
    final result = await usecase(tFiltro);

    // Assert
    expect(result.isRight(), true);
    expect(result.fold((l) => null, (r) => r), tResultado);
    verify(() => mockRepository.buscarPartidas(tFiltro)).called(1);
    verifyNoMoreInteractions(mockRepository);
  });

  test('Deve retornar falha quando o repository falhar', () async {
    // Arrange
    when(() => mockRepository.buscarPartidas(any()))
        .thenAnswer((_) async => Left(Failure(message: 'Erro no banco')));

    // Act
    final result = await usecase(tFiltro);

    // Assert
    expect(result.isLeft(), true);
    expect(result.fold((l) => l.message, (r) => null), 'Erro no banco');
    verify(() => mockRepository.buscarPartidas(tFiltro)).called(1);
  });
}
