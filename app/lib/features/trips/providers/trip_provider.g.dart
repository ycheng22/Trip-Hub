// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The user's trips from the local cache, refreshed from the server. With an empty cache it waits for the
/// server, so "no trips" is only shown when that is true.

@ProviderFor(trips)
final tripsProvider = TripsProvider._();

/// The user's trips from the local cache, refreshed from the server. With an empty cache it waits for the
/// server, so "no trips" is only shown when that is true.

final class TripsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Trip>>,
          List<Trip>,
          Stream<List<Trip>>
        >
    with $FutureModifier<List<Trip>>, $StreamProvider<List<Trip>> {
  /// The user's trips from the local cache, refreshed from the server. With an empty cache it waits for the
  /// server, so "no trips" is only shown when that is true.
  TripsProvider._()
    : super(
        from: null,
        argument: null,
        retry: noRetry,
        name: r'tripsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tripsHash();

  @$internal
  @override
  $StreamProviderElement<List<Trip>> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<Trip>> create(Ref ref) {
    return trips(ref);
  }
}

String _$tripsHash() => r'2a382ff78ea5c30c18ed50b705c1c22d0f7dae6f';

@ProviderFor(tripById)
final tripByIdProvider = TripByIdFamily._();

final class TripByIdProvider
    extends
        $FunctionalProvider<
          AsyncValue<Trip?>,
          AsyncValue<Trip?>,
          AsyncValue<Trip?>
        >
    with $Provider<AsyncValue<Trip?>> {
  TripByIdProvider._({
    required TripByIdFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'tripByIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$tripByIdHash();

  @override
  String toString() {
    return r'tripByIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<AsyncValue<Trip?>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<Trip?> create(Ref ref) {
    final argument = this.argument as String;
    return tripById(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<Trip?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<Trip?>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is TripByIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$tripByIdHash() => r'fbae38f0187ce0b89ca22174ad77950a7f58f234';

final class TripByIdFamily extends $Family
    with $FunctionalFamilyOverride<AsyncValue<Trip?>, String> {
  TripByIdFamily._()
    : super(
        retry: null,
        name: r'tripByIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TripByIdProvider call(String tripId) =>
      TripByIdProvider._(argument: tripId, from: this);

  @override
  String toString() => r'tripByIdProvider';
}

@ProviderFor(TripController)
final tripControllerProvider = TripControllerProvider._();

final class TripControllerProvider
    extends $AsyncNotifierProvider<TripController, void> {
  TripControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tripControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tripControllerHash();

  @$internal
  @override
  TripController create() => TripController();
}

String _$tripControllerHash() => r'17c31042ba3a8d7e9c6a833cbad24473f1baa332';

abstract class _$TripController extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
