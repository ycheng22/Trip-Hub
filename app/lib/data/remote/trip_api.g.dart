// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(tripApi)
final tripApiProvider = TripApiProvider._();

final class TripApiProvider
    extends $FunctionalProvider<TripApi, TripApi, TripApi>
    with $Provider<TripApi> {
  TripApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tripApiProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tripApiHash();

  @$internal
  @override
  $ProviderElement<TripApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TripApi create(Ref ref) {
    return tripApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TripApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TripApi>(value),
    );
  }
}

String _$tripApiHash() => r'ce6573b9f86bcc016c6f48dc679548ed968b1aba';
