// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'external_data_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// [codesCsv] is a comma-separated, sorted list of IATA codes (stable family key).

@ProviderFor(airports)
final airportsProvider = AirportsFamily._();

/// [codesCsv] is a comma-separated, sorted list of IATA codes (stable family key).

final class AirportsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<AirportDto>>,
          List<AirportDto>,
          FutureOr<List<AirportDto>>
        >
    with $FutureModifier<List<AirportDto>>, $FutureProvider<List<AirportDto>> {
  /// [codesCsv] is a comma-separated, sorted list of IATA codes (stable family key).
  AirportsProvider._({
    required AirportsFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'airportsProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$airportsHash();

  @override
  String toString() {
    return r'airportsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<AirportDto>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<AirportDto>> create(Ref ref) {
    final argument = this.argument as String;
    return airports(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is AirportsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$airportsHash() => r'8a250f6f2a9d2ee2b2832b48854899376092c7d4';

/// [codesCsv] is a comma-separated, sorted list of IATA codes (stable family key).

final class AirportsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<AirportDto>>, String> {
  AirportsFamily._()
    : super(
        retry: null,
        name: r'airportsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// [codesCsv] is a comma-separated, sorted list of IATA codes (stable family key).

  AirportsProvider call(String codesCsv) =>
      AirportsProvider._(argument: codesCsv, from: this);

  @override
  String toString() => r'airportsProvider';
}

@ProviderFor(weather)
final weatherProvider = WeatherFamily._();

final class WeatherProvider
    extends
        $FunctionalProvider<
          AsyncValue<WeatherDto>,
          WeatherDto,
          FutureOr<WeatherDto>
        >
    with $FutureModifier<WeatherDto>, $FutureProvider<WeatherDto> {
  WeatherProvider._({
    required WeatherFamily super.from,
    required (String, DateTime) super.argument,
  }) : super(
         retry: noRetry,
         name: r'weatherProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$weatherHash();

  @override
  String toString() {
    return r'weatherProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<WeatherDto> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<WeatherDto> create(Ref ref) {
    final argument = this.argument as (String, DateTime);
    return weather(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is WeatherProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$weatherHash() => r'a10fa4af02f0a475695f21f85fe640d421c23d0d';

final class WeatherFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<WeatherDto>, (String, DateTime)> {
  WeatherFamily._()
    : super(
        retry: noRetry,
        name: r'weatherProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  WeatherProvider call(String iata, DateTime atUtc) =>
      WeatherProvider._(argument: (iata, atUtc), from: this);

  @override
  String toString() => r'weatherProvider';
}

@ProviderFor(faaStatus)
final faaStatusProvider = FaaStatusFamily._();

final class FaaStatusProvider
    extends
        $FunctionalProvider<
          AsyncValue<FaaStatusDto>,
          FaaStatusDto,
          FutureOr<FaaStatusDto>
        >
    with $FutureModifier<FaaStatusDto>, $FutureProvider<FaaStatusDto> {
  FaaStatusProvider._({
    required FaaStatusFamily super.from,
    required String super.argument,
  }) : super(
         retry: noRetry,
         name: r'faaStatusProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$faaStatusHash();

  @override
  String toString() {
    return r'faaStatusProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<FaaStatusDto> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<FaaStatusDto> create(Ref ref) {
    final argument = this.argument as String;
    return faaStatus(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is FaaStatusProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$faaStatusHash() => r'c96fec610e436e6cfb8adf6314e3ed4062dd3943';

final class FaaStatusFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<FaaStatusDto>, String> {
  FaaStatusFamily._()
    : super(
        retry: noRetry,
        name: r'faaStatusProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  FaaStatusProvider call(String iata) =>
      FaaStatusProvider._(argument: iata, from: this);

  @override
  String toString() => r'faaStatusProvider';
}
