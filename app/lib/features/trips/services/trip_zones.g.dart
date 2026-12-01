// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_zones.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(tripZones)
final tripZonesProvider = TripZonesFamily._();

final class TripZonesProvider
    extends
        $FunctionalProvider<
          AsyncValue<TripZones>,
          TripZones,
          FutureOr<TripZones>
        >
    with $FutureModifier<TripZones>, $FutureProvider<TripZones> {
  TripZonesProvider._({
    required TripZonesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'tripZonesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$tripZonesHash();

  @override
  String toString() {
    return r'tripZonesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<TripZones> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<TripZones> create(Ref ref) {
    final argument = this.argument as String;
    return tripZones(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is TripZonesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$tripZonesHash() => r'14f33f9b0cb18d6c0927be6881b99c4b310e9ac0';

final class TripZonesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<TripZones>, String> {
  TripZonesFamily._()
    : super(
        retry: null,
        name: r'tripZonesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  TripZonesProvider call(String tripId) =>
      TripZonesProvider._(argument: tripId, from: this);

  @override
  String toString() => r'tripZonesProvider';
}
