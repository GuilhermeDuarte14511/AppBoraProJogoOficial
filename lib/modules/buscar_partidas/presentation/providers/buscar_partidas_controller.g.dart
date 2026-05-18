// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'buscar_partidas_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BuscarPartidasController)
final buscarPartidasControllerProvider = BuscarPartidasControllerProvider._();

final class BuscarPartidasControllerProvider
    extends $NotifierProvider<BuscarPartidasController, BuscarPartidasState> {
  BuscarPartidasControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'buscarPartidasControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$buscarPartidasControllerHash();

  @$internal
  @override
  BuscarPartidasController create() => BuscarPartidasController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BuscarPartidasState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BuscarPartidasState>(value),
    );
  }
}

String _$buscarPartidasControllerHash() =>
    r'ca4e7e23fd0c5fefb6af44b8d17bc548ad2b855c';

abstract class _$BuscarPartidasController
    extends $Notifier<BuscarPartidasState> {
  BuscarPartidasState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<BuscarPartidasState, BuscarPartidasState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BuscarPartidasState, BuscarPartidasState>,
              BuscarPartidasState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
