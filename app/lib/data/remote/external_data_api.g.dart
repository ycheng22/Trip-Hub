// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'external_data_api.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(externalDataApi)
final externalDataApiProvider = ExternalDataApiProvider._();

final class ExternalDataApiProvider
    extends
        $FunctionalProvider<ExternalDataApi, ExternalDataApi, ExternalDataApi>
    with $Provider<ExternalDataApi> {
  ExternalDataApiProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'externalDataApiProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$externalDataApiHash();

  @$internal
  @override
  $ProviderElement<ExternalDataApi> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ExternalDataApi create(Ref ref) {
    return externalDataApi(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ExternalDataApi value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ExternalDataApi>(value),
    );
  }
}

String _$externalDataApiHash() => r'4a1a0f9df4010e4ab08b2a03a884146f4be5a46d';
