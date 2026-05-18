// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'buscar_partidas_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sharedPreferences)
final sharedPreferencesProvider = SharedPreferencesProvider._();

final class SharedPreferencesProvider
    extends
        $FunctionalProvider<
          SharedPreferences,
          SharedPreferences,
          SharedPreferences
        >
    with $Provider<SharedPreferences> {
  SharedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesHash();

  @$internal
  @override
  $ProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedPreferences create(Ref ref) {
    return sharedPreferences(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedPreferences>(value),
    );
  }
}

String _$sharedPreferencesHash() => r'376d8874ef848b70579925fce22c0cd72ac122a0';

@ProviderFor(buscarPartidasDataSource)
final buscarPartidasDataSourceProvider = BuscarPartidasDataSourceProvider._();

final class BuscarPartidasDataSourceProvider
    extends
        $FunctionalProvider<
          BuscarPartidasDataSource,
          BuscarPartidasDataSource,
          BuscarPartidasDataSource
        >
    with $Provider<BuscarPartidasDataSource> {
  BuscarPartidasDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'buscarPartidasDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$buscarPartidasDataSourceHash();

  @$internal
  @override
  $ProviderElement<BuscarPartidasDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BuscarPartidasDataSource create(Ref ref) {
    return buscarPartidasDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BuscarPartidasDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BuscarPartidasDataSource>(value),
    );
  }
}

String _$buscarPartidasDataSourceHash() =>
    r'38367d2d3d5dc51cbddb7165dab4bead37b03074';

@ProviderFor(buscarPartidasLocalDataSource)
final buscarPartidasLocalDataSourceProvider =
    BuscarPartidasLocalDataSourceProvider._();

final class BuscarPartidasLocalDataSourceProvider
    extends
        $FunctionalProvider<
          BuscarPartidasLocalDataSource,
          BuscarPartidasLocalDataSource,
          BuscarPartidasLocalDataSource
        >
    with $Provider<BuscarPartidasLocalDataSource> {
  BuscarPartidasLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'buscarPartidasLocalDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$buscarPartidasLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<BuscarPartidasLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BuscarPartidasLocalDataSource create(Ref ref) {
    return buscarPartidasLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BuscarPartidasLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BuscarPartidasLocalDataSource>(
        value,
      ),
    );
  }
}

String _$buscarPartidasLocalDataSourceHash() =>
    r'4add68919716e3b8ac3440793a1582215f8bfd14';

@ProviderFor(buscarPartidasRepository)
final buscarPartidasRepositoryProvider = BuscarPartidasRepositoryProvider._();

final class BuscarPartidasRepositoryProvider
    extends
        $FunctionalProvider<
          BuscarPartidasRepository,
          BuscarPartidasRepository,
          BuscarPartidasRepository
        >
    with $Provider<BuscarPartidasRepository> {
  BuscarPartidasRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'buscarPartidasRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$buscarPartidasRepositoryHash();

  @$internal
  @override
  $ProviderElement<BuscarPartidasRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BuscarPartidasRepository create(Ref ref) {
    return buscarPartidasRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BuscarPartidasRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BuscarPartidasRepository>(value),
    );
  }
}

String _$buscarPartidasRepositoryHash() =>
    r'536ec303cca86622cc4a5d01a642e595fe8650f5';

@ProviderFor(buscarPartidasUseCase)
final buscarPartidasUseCaseProvider = BuscarPartidasUseCaseProvider._();

final class BuscarPartidasUseCaseProvider
    extends
        $FunctionalProvider<
          BuscarPartidasUseCase,
          BuscarPartidasUseCase,
          BuscarPartidasUseCase
        >
    with $Provider<BuscarPartidasUseCase> {
  BuscarPartidasUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'buscarPartidasUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$buscarPartidasUseCaseHash();

  @$internal
  @override
  $ProviderElement<BuscarPartidasUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BuscarPartidasUseCase create(Ref ref) {
    return buscarPartidasUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BuscarPartidasUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BuscarPartidasUseCase>(value),
    );
  }
}

String _$buscarPartidasUseCaseHash() =>
    r'e229a7def5166e5f5dfbbb9205a6298d1ecff85d';
